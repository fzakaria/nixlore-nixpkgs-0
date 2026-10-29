From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xmage: 1.4.60-dev_2026-06-28_13-19 -> 1.4.62-dev_2026-10-03_20-47
Date: Thu, 29 Oct 2026 00:58:06 +0000
Message-ID: <580326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580326
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates xmage to the latest release and switches it to the upstream GitHub releases so it can be updated automatically.

- `src` now comes from https://github.com/magefree/mage/releases instead of `xmage.today/files`. The release file is byte-identical, so the hash is unchanged.
- Adds `passthru.updateScript`. Release assets are named after a build timestamp (`mage-full_1.4.62-dev_2026-10-03_20-47.zip`) that can't be derived from the tag (`xmage_1.4.62V1`), so `nix-update` can't handle this alone. The script reads both from the latest GitHub release, writes `passthru.tag`, and runs `update-source-version` for the version and hash.
- `homepage` → `https://xmage.today/` (`xmage.de` no longer responds), adds `changelog`, `sha256` → `hash`.

The update script was tested by rolling the package back to 1.4.61 and running it: it restored the current version, tag and hash exactly, and a second run is a no-op.

The second commit was written with AI assistance (Claude Code, Claude Opus 5.5) and carries an `Assisted-by:` trailer, per the automation/AI policy. I reviewed the changes and tested the build.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580326
base-commit: 35a249035ced9f9c4c79432703cd347c3083c1ca
