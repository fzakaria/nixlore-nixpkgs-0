From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ktfmt: 0.51 -> 0.61
Date: Sat, 24 Jan 2026 10:55:17 +0000
Message-ID: <483326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483326
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/facebook/ktfmt/blob/main/CHANGELOG.md#061 to https://github.com/facebook/ktfmt/blob/main/CHANGELOG.md#052

In [v0.57](https://github.com/facebook/ktfmt/commit/81277c3359d082cd5f3630a786a7b18c5bb11acf) ktfmt removed their maven setup and replaced it with gradle. So I updated the package to use `gradle.fetchDeps` following the gradle [manual](https://nixos.org/manual/nixpkgs/stable/#gradle).

I'm not quite sure what changed but building ktfmt's IDEA plugin now seems to require the builtin `hdiutil` executable on darwin, which would require some special handling. I couldn't find any prior art for this in nixpkgs so I just opted to disable the IDEA plugin on darwin, please let me know if there is a better solution :)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/483326
base-commit: 4dadbbb8976a6f291c250f6546b55c2651238c2a
