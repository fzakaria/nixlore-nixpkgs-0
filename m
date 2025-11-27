From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {xp-pen-deco-01-v2-driver,xp-pen-g430-driver}: drop
Date: Thu, 27 Nov 2025 23:30:40 +0000
Message-ID: <465773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465773
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/213263
Fixes https://github.com/NixOS/nixpkgs/issues/424193
Closes https://github.com/NixOS/nixpkgs/pull/427534

This unifies the XPPen drivers and keeps only the 2 major versions: `xppen_3` and `xppen_4`.

For deco there is only version 4 is listed at https://www.xp-pen.com/download/deco-01-v2.html
To use it you can do:
```nix
{
  programs.xppen.enable = true;
}
```
For g430 only version 3 is listed at https://www.xp-pen.com/download/star-g430.html
To use it you can do:
```nix
{ pkgs, ... }:
{
  program.xppen = {
    enable = true;
    package = pkgs.xppen_3;
  }
}
```
When migrating from the dropper packages, a bigger change is the driver doesn't need to be started as root, the NixOS module generates the files needed where root was used.
There were some build inputs in the dropped packages that are not in `xppen_3` or `xppen_4`, while some people tested those drivers, if you experience new issues let me know.

Testing would be welcome from people who use the used one of the previous packages :)
cc @guylamar2006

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465773
base-commit: cc93bc116ebf95b519c4d76f7a2b925414b47f7b
