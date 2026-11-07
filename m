From: "rohan879" <rohan879@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] herdr-core: 0.1.15 -> 0.1.18, herdr-desktop: 0.1.10 -> 0.1.13
Date: Sat, 07 Nov 2026 19:13:50 +0000
Message-ID: <584646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584646
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates herdr-core and herdr-desktop together. Upstream releases them as a pair, and the app runs the core from the herdr-core package.

Changelogs:
- https://github.com/herdrdev/herdr-core/blob/v0.1.18/CHANGELOG.md
- https://github.com/herdrdev/herdr-app/blob/v0.1.13/CHANGELOG.md

herdr-desktop fails to build on master right now. Since #537108, cargoSetupHook makes zstd-sys link the system zstd, which the package did not provide. The second commit adds pkg-config and zstd, like the other "fix build with system libs" commits. With it, 0.1.10 builds and passes its tests again.

The r-ryantm attempts failed on test failures in the sandbox. The tests in these releases expect /var/tmp, /bin/bash, /bin/test, curl, git, jq, openssl and fonts, so the bumps point them at store paths and $TMPDIR and add check inputs. Four more desktop tests are skipped, each with its reason in a comment: three find-bar tests read element bounds that only debug builds record, and one needs /usr/bin and a /bin/sh that is not BusyBox.

Only x86_64-linux was built. Both packages already skip their tests on Darwin, and the Darwin-only patches still match the new sources, but Darwin is untested. I have been using both versions on NixOS through an overlay since this morning.

Assisted-by: Claude Code (Claude Opus 5.5)

nixpkgs-review result (x86_64-linux, commit a2008e937ced)
✅ 2 packages built:
- herdr-core
- herdr-desktop

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584646
base-commit: 8d102d0206782452639df4eecb6dcbb6d0deb0f4
