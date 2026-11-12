From: "athanclark" <athanclark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] openchronology-server, openchronology-desktop: init at 0.27.0; nixos/openchronology: init
Date: Thu, 12 Nov 2026 06:01:40 +0000
Message-ID: <587041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587041
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [OpenChronology](https://github.com/openchronology/timeline-app), an editor and publishing platform for timelines whose times are exact (arbitrary-precision rationals). I'm its author and will maintain these packages.

- `openchronology-server` 0.27.0: the web server (Next.js platform and editor). It includes `och-convert`, its Rust file converter, as `passthru.och-convert`, and the commands `openchronology-{server,migrate,mail,syslog,github,journald,reset-admin-password}`, `och-import-logs` and `och-import-github`. It is laid out as upstream's Debian package installs it.
- `openchronology-desktop` 0.27.0: the Tauri desktop app. It builds from the same release, so it reuses the server's `src` and `npmDeps` rather than pinning them twice.
- `postgresqlPackages.pgmp` 1.0.6: [pgmp](https://github.com/dvarrazzo/pgmp), arbitrary-precision integers and rationals for PostgreSQL. The server stores its times with it.
- `services.openchronology`: a NixOS module that runs the server with a local PostgreSQL and pgmp, a generated encryption key, the migration before each start, and hardened units. Optional extras:
  - the mail worker;
  - the syslog, GitHub and journald receivers, under their own user;
  - an nginx virtual host.
- `maintainers: add athanclark`.

Notes for review:
- `npmFlags = [ "--ignore-scripts" ]`, because install scripts would download Playwright browsers and prebuilt binaries the lockfile already provides.
- `makeCacheWritable = true`, because the lockfile has one `file:` dependency, a vendored tarball in the repository, which npm adds to its cache.
- `autoPatchelfHook` patches the prebuilt `sharp`/libvips that Next.js uses for images.
- The module and its test are adapted from upstream's own flake (`nix/`), whose CI runs the same test.

Tests:
- `nixosTests.openchronology` (also `openchronology-server.tests.nixos`) boots the module behind nginx. A client signs in as the configured administrator, saves a timeline, finds it in search, and downloads it as an `.och` file made by `och-convert`. The test also checks that:
  - pgmp is installed in the database;
  - the generated key survives a restart;
  - the syslog receiver runs as its own user, which can't read the server's key or log in to its database.
- `openchronology-server.tests.och-convert` writes a timeline to an `.och` file and reads it back, its exact time intact.

Changelog: https://github.com/openchronology/timeline-app/releases/tag/v0.27.0

The packages, module and tests were written with Claude Code (Claude Opus 5.5) and reviewed by me; the commits carry `Assisted-by:` trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (built under QEMU user emulation, along with `tests.och-convert`)
  - [ ] aarch64-darwin (Linux only)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (The NixOS test runs `openchronology-server`, `openchronology-migrate`, `openchronology-syslog` and `och-convert`. The desktop app, mail worker, GitHub and journald receivers and `reset-admin-password` were built but not run.)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (Locally on x86_64-linux, with `nixpkgs-review rev`: 8 packages built.)
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nixpkgs-review` result (x86_64-linux)
- ⏩ 2 packages blacklisted: `nixos-install-tools`, `tests.nixos-functions.nixos-test`
- ✅ 8 packages built: `openchronology-server`, `openchronology-desktop`, `postgresqlPackages.pgmp` (`postgresql18Packages.pgmp`), `postgresql14Packages.pgmp`, `postgresql15Packages.pgmp`, `postgresql16Packages.pgmp`, `postgresql17Packages.pgmp`, `postgresql19Packages.pgmp`

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587041
base-commit: f53c4d9117f4b1f49286f043c201d620fb4c6229
