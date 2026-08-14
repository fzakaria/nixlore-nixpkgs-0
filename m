From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perses: 0.53.1 -> 0.54.0
Date: Fri, 14 Aug 2026 16:41:04 +0000
Message-ID: <552704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552704
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release: https://github.com/perses/perses/releases/tag/v0.54.0

This is a security-relevant update — upstream "strongly recommend[s] to upgrade to this version as soon as possible":

- [CVE-2026-63445](https://github.com/perses/perses/security/advisories/GHSA-vr5f-w35q-98jp): unvalidated project parameter enables filesystem path traversal
- [CVE-2026-63199](https://github.com/perses/perses/security/advisories/GHSA-4227-9989-jrhx): missing authorization in datasource proxy allows cross-scope secret disclosure

Other notable changes:

- New plugins bundled by default: Jaeger, GreptimeDB, Splunk, LogExplorer, AlertManager, OpenSearch (`plugins.nix` regenerated via the package's own `update.sh`; all existing plugins bumped to the versions pinned by the release's `scripts/plugin/plugin.yaml`)
- Sub-folder system for organizing dashboards, keyboard shortcuts
- UI stability fixes, including tolerating resources served without a `spec` (perses/perses#3998) — an actual home-page crash on 0.53.1 with the file-based database
- npm package restructuring (`@perses-dev/core` deprecated in favor of `@perses-dev/spec` / `@perses-dev/client`) — internal to the UI build, no packaging impact

Packaging adjustments needed for this release:

- `@rspack/cli` 2.x gets installed into the workspace-level `ui/app/node_modules`, outside what `npmConfigHook`'s shebang patching covers, so the sandboxed UI build failed with `/usr/bin/env: bad interpreter`. Fixed by running `patchShebangs "$npmRoot"` in `preBuild`.
- The bundled plugin set now extracts to ~260 MiB (was under 256 MiB), which overflowed the test VM's `/run` tmpfs (25% of the default 1 GiB RAM) and made `nixosTests.perses` fail with ENOSPC. Fixed by giving the test VM 2 GiB.
  - Follow-up worth discussing: the module extracts those ~260 MiB into `/run/perses/plugins` (tmpfs, i.e. RAM) on every boot on real systems too. Pointing the plugin path at the state directory instead might be the better long-term default — happy to prepare that as a separate PR.

Also adds myself (@byteflavour) as co-maintainer — I run Perses from nixpkgs in production and am happy to help keep it current.

cc @fooker (current maintainer)

**AI disclosure** (per the [automation/AI policy]): this update was prepared with Claude Code (Claude Fable 5); the version/hash updates come from the package's own `update.sh` (nix-update), and the result was verified by a local `nix-build -A perses` (install check included) and `nixosTests.perses`, reviewed and submitted by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nixosTests.perses`)
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552704
base-commit: efe086caabf45edea881f421511be86172fcb676
