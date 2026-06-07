From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] throne: 1.1.2 -> 1.2.2
Date: Sun, 07 Jun 2026 12:54:43 +0000
Message-ID: <529124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529124
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: https://github.com/NixOS/nixpkgs/issues/547372
Closes: https://github.com/NixOS/nixpkgs/issues/546562

https://github.com/throneproj/Throne/releases

I changed some things about packaging.
First, `modRoot` is used instead of `sourceRoot` so that the patches used by the GUI and the Core can have the same root instead of being relative to `core/server` in the Core case.

Second, I finally figured out why `vendorProxy = true` was needed previously (because `buildGoModule` is very stupidly designed), and I finally managed to do vendoring without it.
This means that I can patch/use files from the vendor directory.
Because upstream uses a `cronet-go` distribution that has everything prebuilt, I copy the necessary `libcronet.so` file from the vendor dir to `$out` and I edit the library loader to use the copied `.so` file.
Do note that technically, `libcronet.so` could be built from source, but the source is `chromium`'s entire network stack, and I know how cursed building chromium is inside nixpkgs.

Third, the update script no longer uses the hack to update core's vendorHash, instead, `nix-update` can take `--subpackage core` flags to do it properly.

## Things done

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/529124
base-commit: 5150e2cee46ba99ca32bead2fec5f2484b2271ff
