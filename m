From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Fri, 03 Apr 2026 22:56:31 +0000
Message-ID: <506429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libfdt does not provide helpful error messages when failing to apply a devicetree overlay; it simply reports:
```
libfdt.FdtException: pylibfdt error -1: FDT_ERR_NOTFOUND
```
ufdt_apply_overlay instead provides a bit more helpful message:
```
ERROR: ufdt_overlay_do_fixups():Couldn't find 'foo' symbol in main dtb
ERROR: ufdt_overlay_apply():failed to perform fixups in overlay
```
Instead of using pylibfdt's fdt_overlay_apply, shell out to ufdt_apply_overlay when using `hardware.deviceTree.overlays`. This is a little less ideal than FFI used today, but apply_overlays is not performance sensitive and we get much more helpful output when things go wrong.

This PR also packages ufdt from [AOSP](https://android.googlesource.com/platform/system/libufdt/+/refs/heads/main-kernel)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506429
base-commit: d342f0d62ea57eae06fb45cb09710b8423795d11
