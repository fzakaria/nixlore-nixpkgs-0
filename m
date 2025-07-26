From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: add new function that overrides possible args of drv
Date: Sat, 26 Jul 2025 07:43:48 +0000
Message-ID: <428540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428540
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday, I created #428418, which allows users to reference the final package. While working on that, I remembered my previous work on the sway module (#267261). The function from that PR was later moved to `wayland/lib.nix` in #240989. Looking at my old, ugly code made me want to play with it - at least just remove `with lib;`.

As I started tinkering with it, I had an idea: what if we added this function to lib? And even more - why not use it in `mkPackageOption`? It seems that overriding packages based on options is common practice in nixpkgs. So why not standardize it?

___

At this point, I've added `lib.overridePossibleArgs`, which works similarly to `genFinalPackage` from `wayland/lib.nix`, but instead of applying the override only if all args are available in the override function, it filters out arguments that the override function cannot handle.

Next week, I’d like to add documentation and integrate this into `mkPackageOption` by introducing a new argument (`applyOverride`), which would adds an apply argument in option declaration like those in the sway, hyprland, and river modules.

I'm opening this as a draft for now to kick off the discussion. So, wdyt?  About the idea itself? The function/argument naming?

@infinisil @roberth

## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428540
base-commit: 8af8b818b7238a198b0a74d638dd6464cfb0d836
