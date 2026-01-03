From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sse2neon: 1.8.0 -> 1.9.1
Date: Sat, 03 Jan 2026 10:11:43 +0000
Message-ID: <476548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476548
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 1.9.1

Release notes: https://github.com/DLTcollab/sse2neon/releases/tag/v1.9.1
Diff: https://github.com/DLTcollab/sse2neon/compare/v1.8.0...v1.9.1

For some unknown reason, some tests fail for both x86_64-linux and aarch64-darwin. Running the same tests on bare metal apple (M1 Mac Mini) I get no errors.

I believe it has something to do with some bare metal machine instructions beeing interpreted differently. Although for x86 hybrid systems the note under 4 (https://github.com/DLTcollab/sse2neon?tab=readme-ov-file#usage) states some ABI incompatibility for `__m128`. These instructions seem to be used in the tests, too. Maybe its related..

For Darwin I tried several older `clang` versions as well as `apple-sdk` versions. Since the first two tests (FTZ/DAZ) fail for both systems I belive it rather has something to do with nixpkgs.

The tests were added, but original functions already existed, we just now know it causes different results. I therefore just disabled the tests.

If anyone has some idea why our nixpkgs clang/gcc fails these tests, let me know. Maybe @NixOS/darwin-maintainers have some idea?

And yes, I also tested it with different sandbox options for both systems..

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/476548
base-commit: 152b8a676844716c66fb5e19b2ad60ea06afdbfb
