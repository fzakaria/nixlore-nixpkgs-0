From: "BCNelson" <BCNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/frigate: allow custom database paths with hardening enabled
Date: Sat, 03 Oct 2026 19:51:07 +0000
Message-ID: <569945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569945
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardening added in b453b6ed6cfe (`nixos/frigate: harden runtime execution environment`) sets `ProtectSystem = "strict"`. A `services.frigate.settings.database.path` outside of `/var/lib/frigate` therefore becomes read-only, and frigate fails on startup with `sqlite3.OperationalError: unable to open database file`. SQLite also needs write access to the database's directory for its journal/WAL files.

- Add the database directory to `ReadWritePaths` when it is outside the state directory.
- If the database is below `/home`, `/root` or `/run/user`, disable `ProtectHome` and emit a warning, since those paths would otherwise be hidden.
- Extend the NixOS test with two containers that use a database in `/srv/frigate` and `/home/frigate`. Without the module fix, both fail with the error above.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This change, including the commits and this description, was written with the help of Claude Code (claude-opus-5-5). The commits carry `Assisted-by:` trailers.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569945
base-commit: 14339af91b55617027d6046a639320dd182fd5e7
