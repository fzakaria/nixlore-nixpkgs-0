From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dxmt: init at 0.80
Date: Mon, 11 May 2026 18:55:14 +0000
Message-ID: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

D3D10/11 support for macOS using Metal.
This is quite handy as vkd3d-proton does not support macOS, and furthermore DXMT is (anecdotally) faster than Apple's proprietary D3DMetal for D3D11 because it doesn't get translated to D3D12.

I am aware that `x86_64-darwin` support is being sunset, but this currently has plenty of utility for `aarch64-darwin` systems running Windows games under Wine+Rosetta2 (at least that's my use case).

### Notes
I do not think building MinGW with the Win32 thread model is necessary, I just cargo culted it from the DXVK derivation.

winecrt0.patch is meant to address what I believe are corrupted static archives from the Wine derivation:
```
$ ar t result-wine/lib/wine/x86_64-windows/libwinecrt0.a
/
arm64ec.o
crt_dllmain.o
crt_fltused.o
debug.o
delay_load.o
dll_canunload.o
dll_main.o
dll_register.o
dll_version.o
exception.o
exe16_entry.o
register.o
setjmp.o
stub.o
unix_lib.o

$ nm -A result-wine/lib/wine/x86_64-windows/libwinecrt0.a
nm: error: result-wine/lib/wine/x86_64-windows/libwinecrt0.a(/): The end of the file was unexpectedly encountered
```
I don't know if this is due to how Wine is packaged in nixpkgs or if this is an upstream bug (unlikely), but this prevents the linker from finding symbols that are in `libwinecrt0.a`.
I would prefer to address this in Wine instead of adding a hacky workaround here, but I lack and know-how to make the fix.

cc @reckenrode

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

dxmt: init at 0.80

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519111
base-commit: 24a7c50bfd82ae66b0ae2e423951fc013d982679
