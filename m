From: "LocNguyenHuu" <LocNguyenHuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rockxy: init at 0.36.0+53
Date: Thu, 27 Aug 2026 02:59:40 +0000
Message-ID: <556901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556901
X-GitHub-Login: LocNguyenHuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages Rockxy 0.36.0 build 53 for `aarch64-darwin` from the official signed and notarized upstream DMG.

The derivation:

- installs the app bundle under `$out/Applications`
- extracts the APFS-formatted DMG with `_7zz`, preserving symlinks and excluding Apple extended-attribute streams that would otherwise corrupt the signed bundle
- verifies both `CFBundleShortVersionString` and `CFBundleVersion`
- preserves the signed bundle by disabling fixup
- marks the binary distribution as unfree and `binaryNativeCode`
- disables Hydra builds because redistribution is restricted
- includes an updater sourced from the public `releases/latest.json` metadata

Rockxy is a native macOS application and does not support NixOS or Linux. Current nixpkgs master has also dropped `x86_64-darwin`, so the package is scoped to `aarch64-darwin`.

Validation performed locally on an `aarch64-darwin` host after reviewer feedback:

- Nix 2.35.2 multi-user installation with daemon sandboxing enabled (`sandbox = true`)
- `nixfmt 1.4.0 --check` passed for both changed Nix files
- whitespace checks passed for both PR commits
- `nix-build . -A rockxy --arg config '{ allowUnfree = true; }' --no-out-link` passed
- the same derivation passed a forced reproducibility rebuild with `--check`
- `versionCheckHook` verified `0.36.0+53`
- `nixpkgs-review pr 556901 -p rockxy --systems aarch64-darwin --extra-nixpkgs-config '{ allowUnfree = true; }'` passed with one package built: `rockxy`
- the app copied into the Nix store passed `codesign --verify --deep --strict` and Gatekeeper assessment (`accepted`, `source=Notarized Developer ID`)
- the GUI app launched successfully from its exact `/nix/store/.../Applications/Rockxy.app` path; the proxy was not enabled during this smoke test

The first local derivation build exposed that the upstream DMG is APFS-formatted and therefore cannot be unpacked by `undmg`. Commit `3719a9474a45` fixes that issue using the established nixpkgs `_7zz` pattern for APFS disk images.

Automation disclosure: this package bootstrap, its two commits, and this pull request summary were prepared with assistance from OpenAI Codex (GPT-5). The submitter remains responsible for the resulting changes and validation.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556901
base-commit: ac84fadbd6640192236f0d66098b6a179a34d069
