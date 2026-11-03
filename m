From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 03 Nov 2026 20:38:10 +0000
Message-ID: <561044.c6614867978@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6614867978
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dbalan thanks, that log was enough to pin it down. This is an upstream bug in `zitadel setup`, and it hits every 2.71.x database that is upgraded straight to a current 4.x. I ran into the same error when migrating my own instance from 2.71.7 to 4.17.3.

What happens, from reading the setup code at v4.20.1:

- zitadel/zitadel@6082e59d47c17a9d54a6b0556b3f31559d7c620a (#12261) changed the SQL of setup step 40 from `CREATE TYPE eventstore.command` to `CREATE TYPE eventstore.command2`, but kept the step's name, `40_init_push_func_v4`. 2.71.7 already has a step with that exact name (creating `eventstore.command`), so on your database it is recorded as done and skipped.
- The same commit switched step `64_change_push_position` to `eventstore.command2[]`, and added step `70_add_eventstore_command_type_enforce_owner_column` to create `command2` on existing databases. But setup runs 70 after 64 ([setup.go L278, L323, L327](https://github.com/zitadel/zitadel/blob/v4.20.1/cmd/setup/setup.go#L278-L327)).
- So this only goes through on databases where step 64 had already run before. Step 64 exists since #10676 (September 2025), and it was backported to 3.4.x. A 2.71.x database has never run it, so 64 runs first and fails with exactly your error. This is probably also why upstream recommends going through the latest 3.4.x first.

Workaround: create the type by hand, then restart `zitadel`. The statement is the one from [`cmd/setup/70.sql`](https://github.com/zitadel/zitadel/blob/v4.20.1/cmd/setup/70.sql) / `40/01_type.sql`, and its `duplicate_object` guard makes it safe to run more than once:

```sql
-- sudo -u postgres psql -d zitadel
DO $$ BEGIN
    CREATE TYPE eventstore.command2 AS (
        instance_id TEXT
        , aggregate_type TEXT
        , aggregate_id TEXT
        , command_type TEXT
        , revision INT2
        , payload JSONB
        , creator TEXT
        , owner TEXT
        , enforce_owner BOOLEAN
    );
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;
```

That is what I did on my own production instance (2.71.7 -> 4.17.3, PostgreSQL): with the type created first, all remaining migrations completed and the instance has been running on it since September. I have not repeated it against 4.20.1, but the relevant setup code is unchanged there. Please take a database backup before trying it.

I will not patch this in nixpkgs: it is an upstream bug that has been in place since June, and it should be fixed in `zitadel setup` itself (for example by having step 64 create the type, or by renaming step 40). As far as I can see there is no upstream issue for it yet.

(Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.)
