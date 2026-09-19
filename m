From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sigtool: move to an updated nix-community fork
Date: Sat, 19 Sep 2026 14:13:00 +0000
Message-ID: <564939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564939
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move sigtool source to nix-community/sigtool
Add support for options required by swift-build
Add support for nested bundle signing (used by lots of real software)
Import a patch which was carried in nixpkgs.

This is a part of the work to get swift-build's swbuild working in nixpkgs (https://github.com/NixOS/nixpkgs/issues/512622) and use it to build real applications like hammerspoon without hacks or rewriting most of the build system.

This change should be purely additive with existing behaviours unchanged. Only the arguments required by swbuild have been added and the nested signing needed for existing apps. (swbuild calls codesign with specific hardcoded arguments) It has been tested, successfully building hammerspoon, alt-tab-macos and passing the standard macos bootstrap build without issues. I also tested a random sample of projects which depend on sigtool as much as time allowed.

Since sigtool has been largely unmaintained for a long time, the original author agreed to move the project to nix-community and gave me the commit rights. I'm happy to be a maintainer for now (but if anyone is more interested, please step in!)

The alternative proposed path of giving rcodesign a compatible interface was raised with upstream, but didn't receive any response. It was easier to add the missing pieces to the existing sigtool project.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
(Extra disclosure: While this PR is obviously manual, some of the new sigtool PRs were done with help of LLMs. All fully reviewed, thoroughly tested, mostly edited. All changes are fully intentional and tests are extended to crosscheck sigtool with host codesign verification.)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564939
base-commit: 1fa0257af6379a221ed873b80399778ec2f678ee
