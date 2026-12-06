DO $$
BEGIN
  IF to_regclass('public.events') IS NULL THEN
    RAISE EXCEPTION 'Cannot rename public.events: source table does not exist.';
  END IF;

  IF to_regclass('public.participants') IS NULL THEN
    RAISE EXCEPTION 'Cannot rename public.participants: source table does not exist.';
  END IF;

  IF to_regclass('public.ritw_events') IS NOT NULL THEN
    RAISE EXCEPTION 'Cannot rename public.events: public.ritw_events already exists.';
  END IF;

  IF to_regclass('public.ritw_participants') IS NOT NULL THEN
    RAISE EXCEPTION 'Cannot rename public.participants: public.ritw_participants already exists.';
  END IF;

  ALTER TABLE public.events RENAME TO ritw_events;
  ALTER TABLE public.participants RENAME TO ritw_participants;
  PERFORM pg_notify('pgrst', 'reload schema');
END;
$$;
