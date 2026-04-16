From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscodium: vscodium.vscodeVersion should be set to latestUpstream
Date: Thu, 16 Apr 2026 19:29:22 +0000
Message-ID: <510692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510692
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done

Closes #505096

VSCodium's `vscodeVersion` was implicitly defaulting to `version` (the VSCodium build number, e.g. `1.112.01907`), which breaks downstream tooling that expects a valid semantic version matching upstream VSCode. The leading zero in the patch component (`1.112.01907`) is not valid semver, and even when parsed, comparisons go wrong (e.g. `1.109.21026` would sort above `1.109.3`).

This PR makes `vscodeVersion` track the actual upstream VSCode tag the VSCodium release is built from (e.g. `1.112.0` for VSCodium `1.112.01907`), keeping `version` as the VSCodium build number for source URL interpolation.

- **`pkgs/applications/editors/vscode/vscodium.nix`**: declare `vscodeVersion` explicitly.
- **`pkgs/applications/editors/vscode/update-vscodium.sh`**:
  - Fetch the upstream VSCode tag via `https://raw.githubusercontent.com/VSCodium/vscodium/refs/tags/<tag>/upstream/stable.json`.
  - Bump `vscodeVersion` independently with `--version-key=vscodeVersion --ignore-same-version --ignore-same-hash`.

## Verification

Tested locally by rolling `vscodium.nix` back to `version = "1.110.11631"` / `vscodeVersion = "1.110.1"`, running the script, and confirming:
- All 6 platform hashes were correctly refreshed for `1.112.01907`.
- `version` bumped to `1.112.01907`.
- `vscodeVersion` bumped to `1.112.0`.
- Resulting `vscodium` builds cleanly and `codium --version` reports `1.112.01907`.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510692
base-commit: e0f1741d330f96834db68715d4f84555d54cc0a8
