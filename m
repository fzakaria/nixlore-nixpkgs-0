From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Fri, 02 Jan 2026 15:58:20 +0000
Message-ID: <475201.c3705648055@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3705648055
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed a runtime error I was getting with Davis:
```
Jan 01 04:03:27 x systemd[1]: Starting Migrate davis database...
Jan 01 04:03:27 x davis-db-migrate-start[28593]: Fatal error: Uncaught LogicException: Symfony Runtime is missing. Try running "composer require symfony/runtime". in /nix/store/s6s218z6kzlvj6k1vdxqw8nanay19l5k-davis-5.3.0/bin/console:21
Jan 01 04:03:27 x davis-db-migrate-start[28593]: Stack trace:
Jan 01 04:03:27 x davis-db-migrate-start[28593]: #0 {main}
Jan 01 04:03:27 x davis-db-migrate-start[28593]:   thrown in /nix/store/s6s218z6kzlvj6k1vdxqw8nanay19l5k-davis-5.3.0/bin/console on line 21
Jan 01 04:03:28 x systemd[1]: davis-db-migrate.service: Main process exited, code=exited, status=255/EXCEPTION
Jan 01 04:03:28 x systemd[1]: davis-db-migrate.service: Failed with result 'exit-code'.
Jan 01 04:03:28 x systemd[1]: Failed to start Migrate davis database.
```

Seems to be fixed on this branch

```
Jan 02 15:52:32 x systemd[1]: Starting Migrate davis database...
[...]
Jan 02 15:52:34 x davis-db-migrate-start[55372]:  > [notice] Migrating up to DoctrineMigrations\Version20250421163214
[...]
Jan 02 15:52:34 x davis-db-migrate-start[55372]:  [OK] Successfully migrated to version: DoctrineMigrations\Version20250421163214
Jan 02 15:52:35 x systemd[1]: Finished Migrate davis database.
```
