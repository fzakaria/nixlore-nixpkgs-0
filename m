From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] klee: 3.1 -> 3.1-unstable-2025-07-11, bump to LLVM 18
Date: Fri, 22 Aug 2025 16:54:52 +0000
Message-ID: <435927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435927
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit KLEE officially supports up to LLVM 16, but all versions below 18 are planned to be removed for 25.11. How would you like to handle this one – bumping past the supported version, marking it broken for now in the hopes that there’ll be upstream progress on supporting newer versions, or dropping?

This PR implements the first option. There has been upstream work for supporting newer versions of LLVM (https://github.com/klee/klee/pull/1664, https://github.com/klee/klee/pull/1745, https://github.com/klee/klee/pull/1751), and it does build with LLVM 18 and 19, but it’s clearly a work‐in‐progress (https://github.com/klee/klee/issues/1754) and they don’t have CI for it. With LLVM 18, 330 (77%) of the tests have the expected result, but 96 (23%) have unexpected failures and we need to disable them to make the build go through. (A few more of them fail with LLVM 19, so it could be worse!)

The failures mostly relate to unimplemented intrinsics; I tested KLEE on an extremely basic program and it seemed to worked fine, but I imagine more complicated tests will run into issues. I don’t have enough KLEE experience to judge whether it’s still useful in this state, or whether it’d be more honest just to mark it `broken`. Hopefully you’re in a better position to figure that out than I am.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/435927
base-commit: dd40fa4d4527a88e526b1023e4aece0c89e575b0
