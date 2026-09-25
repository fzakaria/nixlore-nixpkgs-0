From: "northbymidwest" <northbymidwest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] smartgit: 26.1.052 -> 26.1.055, add aarch64-linux support
Date: Fri, 25 Sep 2026 22:25:33 +0000
Message-ID: <566988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566988
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates SmartGit to 26.1.055 and adds `aarch64-linux` to `meta.platforms`.

Changelog: https://www.smartgit.dev/changelogs/changelog-26.1.txt (bug fixes and minor improvements, nothing breaking).

aarch64-linux works without any other changes because everything the package installs is architecture independent:

- The `no-git-linux-amd64` tarball ships both `org.eclipse.swt.gtk.linux.x86_64.jar` and `org.eclipse.swt.gtk.linux.aarch64.jar` in `lib/`.
- The JNA jar bundles `libjnidispatch` for all architectures.
- The only x86_64 binary in the tarball is the bundled `jre/`, which the package does not install, since it runs on `openjdk21` from nixpkgs.
- The upstream launcher script accepts both `x86_64` and `aarch64`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI disclosure

This PR was prepared with Claude Code (Claude Opus 5.5). I reviewed the commits and verified everything works as intended.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566988
base-commit: e371f91fa4179461cab0cc9d0f2002346e7c971f
