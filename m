From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cling: 1.0 -> 1.2-unstable-2025-09-01
Date: Tue, 02 Sep 2025 23:15:59 +0000
Message-ID: <439740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439740
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm I saw you were working on updating Cling in Nixpkgs in https://github.com/root-project/cling/issues/556. I’ve also been poking at the package in preparation for the removal of LLVM 12–17 in Nixpkgs 25.11. I didn’t manage to get it fully working yet, but I thought I’d put up what I have so far for you to look at.

I’ve reused our existing LLVM build infrastructure, and was hoping to replace the existing wrapper with our normal `cc-wrapper` logic, but there is some weirdness around include paths – I’ve tried to bypass Cling’s somewhat dodgy logic to infer include paths itself, but that produced strange results where it would be unable to find any include directories other than the most recently‐added one when parsing an internal `#include <new>` expression, and with `-noruntime` the include paths it searches seemed to change from the first line it processes and all subsequent lines.

Of course, just a simple bump to a version that doesn’t pull in the old LLVM would be sufficient, so those issues may not be a blocker if the previous wrapper still works fine. I’d be happy to review your own work – bumping to the latest Git commit like this, or backporting the relevant patch to the stable release, per your preference – if you want to put up your own PR. But I thought it would be good to share this now.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/439740
base-commit: e21024eae7c10c205b61f62370a07680acf030fc
