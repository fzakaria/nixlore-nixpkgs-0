From: "birkskyum" <birkskyum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] armpc-firmware: init at 0.1.0
Date: Sun, 29 Nov 2026 20:51:26 +0000
Message-ID: <595217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595217
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/birkskyum/armpc-firmware

> Cross-distro installer for ARM PC firmware from `arewearmyet.com` and Windows Update.

Adds `armpc-firmware` 0.1.0 (wrapping `_7zz`, `innoextract`, `msitools`, and `zstd`) and adds `birkskyum` to `maintainers/maintainer-list.nix` (same maintainer commit as #595058, which I will rebase once either lands).

`armpc-firmware` reads the `arewearmyet.com/firmware-sources.json` catalog, downloads and SHA-256 verifies OEM Windows driver packs, unpacks missing device-tree firmware into `/lib/firmware/updates/` or a rootless `--stage-dir` for `hardware.firmware` on NixOS, and retires local copies once packaged `linux-firmware` catches up. `wudrivers` fallback works automatically whenever `wudrivers` is on `PATH` and can be added to `makeWrapperArgs` once #595058 merges.

Packaging and PR preparation assisted by Antigravity (Gemini), reviewed by me, with the upstream Python `unittest` suite passing locally and Nix platform builds verified via Nixpkgs CI.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595217
base-commit: f44fcc555bd0f68e5b02a9eb941ffa81b58c7dbf
