From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] filebrowser-quantum: 1.5.2-stable -> 2.0.2-stable
Date: Sat, 24 Oct 2026 20:24:57 +0000
Message-ID: <578487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578487
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Changelog: https://github.com/gtsteffaniak/filebrowser/blob/v2.0.2-stable/CHANGELOG.md

2.0 is a major release that requires a database migration and config changes (see the [migration guide](https://filebrowserquantum.com/en/docs/getting-started/v2/migration/)), so I added an entry to the 26.11 release notes.

Packaging changes needed for 2.0:
- Upstream now requires Go ≥ 1.27, so the package uses `buildGo127Module`.
- vite now writes its output to `../backend/internal/web/dist`; the frontend build passes `--outDir dist` to keep it inside its own source root.
- The embedded assets moved to `internal/web/embed/` and the version package to `internal/version`; `preBuild` and `ldflags` are updated to match.
- `excludedPackages = [ "/scripts/" ]` stops a helper binary (`setup-gofitz-cgo`) from being installed.
- Some backend tests open database fixtures in `_docker/` for writing, so that directory is made writable.

The second commit fixes `updateScript`. `goModules` inherits `preBuild`, which references the frontend, so nix-update recorded the npm-deps hash mismatch as `vendorHash`. It also never updated `npmDepsHash`, because the frontend wasn't reachable from the package. This PR clears `preBuild` for `goModules` via `overrideModAttrs`, exposes `passthru.frontend` and passes `--subpackage frontend`.

This PR was prepared with Claude Code (Claude Opus 5.5), which made the packaging changes and drafted this description; I reviewed all of it. Both commits carry an `Assisted-by:` trailer.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578487
base-commit: 005ffc4e7edd331e829ff6a2d27ea9625e6a1ce0
