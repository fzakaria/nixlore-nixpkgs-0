From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imnodes: unstable-2024-03-12 -> unstable-2025-06-25
Date: Mon, 30 Mar 2026 23:49:17 +0000
Message-ID: <505138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505138
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No changelog as this is _still_ not a real version but just grab-master-and-slap-a-date-on-it
Diff (tiny): https://github.com/Nelarius/imnodes/compare/8563e1655bd9bb1f249e6552cc6274d506ee788b..b2ec254ce576ac3d42dfb7aef61deadbff8e7211

A note on `imnodes.passthru.tests`:
https://github.com/NixOS/nixpkgs/blob/05cc6179cb3f0c9ef987d7ca41e575f67f2dda7e/pkgs/by-name/im/imnodes/package.nix#L47

results in
```
/build/source/example/main.cpp:4:10: fatal error: imgui_impl_sdl2.h: No such file or directory
    4 | #include <imgui_impl_sdl2.h>
```
So, you'd need to switch from `imgui` as a dependency to `imgui.override { IMGUI_BUILD_SDL2_BINDING = true; }`, only to discover

https://github.com/NixOS/nixpkgs/blob/1a994610b0a597f7c0d8e92677c88d9768bf0e87/pkgs/by-name/im/imgui/package.nix#L139-L152

And I _really_ don't feel like getting into that right now. The tests were broken before, they're still broken, and not relevant to this update (look at the upstream diff)

Maintainer ping: @SomeoneSerge

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`. <- **broken**
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505138
base-commit: ca8e5cbcb57a77ce86a3d8178ec8cf69da2c84da
