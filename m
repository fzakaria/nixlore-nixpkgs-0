From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linenoise: only export static or shared, fix name on macOS
Date: Thu, 17 Sep 2026 11:11:00 +0000
Message-ID: <564177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564177
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The convention on macOS is for shared lib to use the `dylib` flag, and to have the executable bit on (i.e. chmod 755). Additionally, providing both `.a` and `.so` is detrimental for NixOS, as users would typically only care about one and not the other but have no choice but to build (or more likely download from cache) both.

Before:
```console
$ du -sh $(nix-build -A linenoise.all)                       
116K    /nix/store/np7j3rm6jlzqh3bi3irkqxwhyw922clx-linenoise-2.0
$ ls $(nix-build -A linenoise)/lib
liblinenoise.a  liblinenoise.so pkgconfig
```
After (`isStatic == false`):
```console
$ du -sh $(nix-build -A linenoise.all)
 84K    /nix/store/hnbkyzzcgpg06cnz8wcfifsri7f7qy0a-linenoise-2.0
$ ls $(nix-build -A linenoise)/lib
liblinenoise.dylib pkgconfig
```
After (`isStatic == true`):
```console
$ du -sh $(nix-build -A linenoise.all)
 44K    /nix/store/dzm8dvbnwp4195hlrf50f1ydmp9gpxwa-linenoise-2.0
$ ls $(nix-build -A linenoise)/lib
liblinenoise.a pkgconfig
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564177
base-commit: 977be6689effded7f3c02356cbf38169e7ba09ef
