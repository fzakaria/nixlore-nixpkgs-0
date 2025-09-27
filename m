From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ut-1999: fix build in darwin build sandbox
Date: Sat, 27 Sep 2025 18:31:27 +0000
Message-ID: <446726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446726
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This fix allows building with the darwin build sandbox enabled. Before this failed because libiconv was not included in the sandbox, and thus the build failed with errors like this:

```
Running phase: installPhase
iconv_open(UCS-4LE, WINDOWS-1252) failed: Invalid argument
iconv_open(UTF-16LE, WINDOWS-1252) failed: Invalid argument
iconv_open(WINDOWS-1252//IGNORE, UCS-4LE) failed: Invalid argument
iconv_open(WINDOWS-1252//IGNORE, UCS-4LE) failed: Invalid argument
iconv_open(UTF-16LE//IGNORE, UCS-4LE) failed: Invalid argument
iconv_open(UTF-16LE//IGNORE, UCS-4LE) failed: Invalid argument
iconv_open(WINDOWS-1252//IGNORE, UTF-16LE) failed: Invalid argument
iconv_open(UCS-4LE//IGNORE, UTF-16LE) failed: Invalid argument
iconv_open(UCS-4LE//IGNORE, UTF-16LE) failed: Invalid argument
iconv_open(UTF-8//IGNORE, UCS-4LE) failed: Invalid argument
iconv_open(UTF-8//IGNORE, UCS-4LE) failed: Invalid argument
iconv_open(UCS-4LE//IGNORE, UTF-8) failed: Invalid argument
iconv_open(UCS-4LE//IGNORE, UTF-8) failed: Invalid argument
Could not initialize iconv. You are probably missing the iconv libraries. UT cannot start without them
```

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/446726
base-commit: eda33573d34d927a6aac1e4ba9f1c9748a50b2d9
