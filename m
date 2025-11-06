From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Corretto{11,17,21}: update to latest release & build with Gradle8
Date: Thu, 06 Nov 2025 08:22:59 +0000
Message-ID: <459071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459071
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates corretto{11,17,21} to their respective latest versions. Currently, corretto builds fail because Gradle7 is EOL'ed and not supported in nixpkgs anymore. Thus, this PR also converts corretto builds to Gradle8.

[Upstream does not plan to support Gradle8 for corretto <=21](https://github.com/corretto/corretto-21/issues/114#issuecomment-3198171683). I have created patches for each corretto version that allow to build with Gradle8. Unfortunately, the patches differ so we now have 3 of them. The patches are based on the changes in https://github.com/corretto/corretto-jdk/pull/135 (actual [commit](https://github.com/corretto/corretto-jdk/pull/135/commits/cc5a546d2091690b1dfab59d351993ca1e771b12)) but did not apply cleanly. I have manually fixed remaining issues and used only the minimal diff (of the original commit) for my patches. The actual diff to review is 3x the 10 similar lines for each corretto version. The 990+ lines in the diff stem from the patches.

I also tried to `corretto25: init at 25.0.1.9.1` but that build failed and I haven't yet looked into it. I decided to keep this PR smaller for now.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/459071
base-commit: 4d8de03c3ad62267b13e4bbb889882f331dabdaa
