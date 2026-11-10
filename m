From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] treewide: add update scripts to 16 packages pinned to a commit (no rebuilds)
Date: Tue, 10 Nov 2026 22:56:00 +0000
Message-ID: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot (r-ryantm) cannot update these 16 packages. Each one pins its source to a commit (`rev`) and has no `passthru.updateScript`, so the bot uses its generic rewriter, which cannot move a pinned commit. This PR does not update any package: it only adds an update script, so the bot can make the updates itself. One commit per package:

- `sit`, `pim6sd`, `vpnc`, `leftwm-config`, `tacent`, `anarch`, `das_watchdog`, `libnoise`, `miraclecast`: `nix-update-script { extraArgs = [ "--version=branch" ]; }`. The version is `X-unstable-DATE`; the rewriter changes only the version and the source hash stays the same (bot result "hashes equal").
- `emu2`, `footswitch`, `hdl-dump`, `shadowsocks-qtun-plugin`, `attract-mode`, `bloaty`: the same script. The rewriter finds only the release version, which is not newer than the `X-unstable-DATE` version, so the bot skips the package.
- `ptouch-print`: `unstableGitUpdater { tagPrefix = "v"; shallowClone = false; }`. The source is a `fetchgit` of a self-hosted repository, so nix-update stops with "Please specify the version"; the server uses the dumb HTTP transport, which has no shallow clone.

No derivation changes: `nix-instantiate -A <attr>` gives the same `.drv` before and after for all 16 packages (0 rebuilds).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Same `.drv` path before and after for each package.
  - [x] Ran each update script to the newest upstream commit and built the result on x86_64-linux: all 16 work; anarch, das_watchdog, libnoise and miraclecast are already at the newest commit, so the script changes nothing today. The build machine could not use the GitHub API or archives, so the newest commit came from git and the sources were fetched with git.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586446
base-commit: b3d1c28c320c4759bc03f5fd319dc03c318e4122
