From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages: add `overrideAttrsFn` for customizing packages
Date: Tue, 12 Aug 2025 14:00:24 +0000
Message-ID: <433102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433102
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this parameter allows users outside of the llvm infrastructure to apply overrideAttrs to one or more packages within the set and obtain a consistent llvmPackages set. the parameter takes a lambda argument which has the type of the usual overrideAttrs overlay function.

the same overlay function is passed to /all/ packages in the llvm set. so, it is intended that users will provide an `overrideAttrsFn` which detects the current derivation using `pname` and returns the desired overlay for a particular package.

e.g.
```
llvmPackagesSet = recurseIntoAttrs (callPackages ../development/compilers/llvm {
  overrideAttrsFn = f: p: if p.pname == "llvm" then {
    enableTests = false;
  } else {};
});
```
i appreciate that this is a rather large sledgehammer and not a super elegant approach to the problem of llvmPackages customisation. however, i do think it will be useful in the short/medium-term before better solutions are finalised.

that said, i would have no strong objection if the llvm maintainers decide this is not desirable to merge.

this pr should cause no rebuilds.

related to https://github.com/NixOS/nixpkgs/issues/375431

to track: https://www.github.com/NixOS/nixpkgs/pull/436350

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
GitHub: https://github.com/NixOS/nixpkgs/pull/433102
base-commit: ba25eff954db4f7fef1b0933a729555b69891de4
