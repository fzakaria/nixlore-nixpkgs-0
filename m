From: "Quipyowert2" <Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dash: 0.5.12 -> 0.5.13
Date: Tue, 07 Oct 2025 03:20:26 +0000
Message-ID: <449338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449338
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the dash shell to 0.5.13 and fetches two patches which fix two regressions introduced in that version, both typographical errors. The first one was an improperly-inverted if condition and the second one was caused by forgetting to make space for a NUL byte leading to autotools `./configure` script seeing corrupted filenames.

There is a changelog at [dash.git/tree/ChangeLog](https://git.kernel.org/pub/scm/utils/dash/dash.git/tree/ChangeLog), but it is from 2014, and I could not find an up-to-date one. Also, I could not find any unit tests for dash. There are probably lots of packages that depend on dash as it is a popular shell.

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
I ran `nixpkgs-review rev HEAD` on this branch. nixpkgs-review, or more precisely nix-env, was using 13.8 gigs of memory doing... _something?_ ... and then WSL crashed.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
The shell seems to work, I created a new git worktree in my local copy of the dash repository and then ran dash's own configure script using the newly-built dash.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/449338
base-commit: 33816365dec95d16ec20b1670da6a0dd41c07c03
