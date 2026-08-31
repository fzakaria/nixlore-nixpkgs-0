From: "adamcik" <adamcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: use production channel
Date: Mon, 31 Aug 2026 21:10:29 +0000
Message-ID: <558549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549
X-GitHub-Login: adamcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCode only recognizes `dev`, `beta`, `prod`, and `latest` as channel
values. Unknown values fall back to `dev`, while `latest` maps to
`prod`. The selected channel controls channel-gated behavior, e.g.
workspaces, is exposed as a `dev` marker in `opencode web`, and affects
the database path.

Nixpkgs currently sets `OPENCODE_CHANNEL = "stable"`, so the package
unintentionally uses development-channel behavior. It also causes
OpenCode to use the nixpkgs-specific `opencode-stable.db` database path.

Change the channel to `prod`, which uses the upstream production
behavior and canonical `opencode.db` path.

To avoid making existing sessions appear lost after upgrading, switch
from `makeBinaryWrapper` to `makeWrapper` and add a temporary wrapper
workaround. When `opencode-stable.db` exists and `opencode.db` does not,
the wrapper continues using the legacy database and points the user at
migration instructions. Explicit `OPENCODE_DB` configuration takes
precedence, and the workaround can be disabled with
`NIXPKGS_OPENCODE_DISABLE_LEGACY_DB_WORKAROUND=1`.

The wrapper does not rename or modify the database.

Relevant upstream code:

- https://github.com/anomalyco/opencode/blob/v1.18.25/packages/app/vite.js#L8-L13
- https://github.com/anomalyco/opencode/blob/v1.18.25/packages/core/src/database/database.ts

## Migration instructions

> [!NOTE]
> The wrapper does not modify or rename the existing database. Until migration,
> it continues using `opencode-stable.db` when that file exists and the canonical
> `opencode.db` does not.

1. Stop all running OpenCode processes, including `opencode web` instances.
2. Back up the OpenCode data directory:

   * `${XDG_DATA_HOME:-$HOME/.local/share}/opencode`
3. Rename the legacy database:

   * `opencode-stable.db` → `opencode.db`
4. Start OpenCode again and verify the expected sessions are present.

OpenCode uses SQLite and may have `-wal` and `-shm` sidecar files while running,
which is why all OpenCode processes should be stopped before migrating.

If you explicitly set `OPENCODE_DB`, the nixpkgs workaround is not used.

The workaround can also be bypassed with:

```sh
NIXPKGS_OPENCODE_DISABLE_LEGACY_DB_WORKAROUND=1 opencode ...
```

This makes OpenCode use its normal upstream database selection without modifying
the legacy database.


## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558549
base-commit: 0a9fa7cb3a833880f7fad6fc219a9350bf76ba21
