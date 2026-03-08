From: "backspace-phill" <backspace-phill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raygui: fix raygui.pc Cflags
Date: Sun, 08 Mar 2026 16:54:35 +0000
Message-ID: <497949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497949
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the substitution of the IncludePath in Cflags in the generation of the .pc file generation.

Generation Changed from:
```
prefix=/nix/store/9j1lr531f4h536im1cj1s1zy1jzaqih6-raygui
includedir=/nix/store/9j1lr531f4h536im1cj1s1zy1jzaqih6-raygui/include

Name: raygui
Description: Simple and easy-to-use immediate-mode gui library
URL: https://github.com/raysan5/raygui
Version: 4.0
Cflags: -I"{includedir}"
```
To:
```
prefix=/nix/store/qc58diyk3qd1s929wmgj8fkzfhy1cfzm-raygui-4.0
includedir=/nix/store/qc58diyk3qd1s929wmgj8fkzfhy1cfzm-raygui-4.0/include

Name: raygui
Description: Simple and easy-to-use immediate-mode gui library
URL: https://github.com/raysan5/raygui
Version: 4.0
Cflags: -I/nix/store/qc58diyk3qd1s929wmgj8fkzfhy1cfzm-raygui-4.0/include

```
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497949
base-commit: 25a3452d36597e1a34cffb789e609403d25f98df
