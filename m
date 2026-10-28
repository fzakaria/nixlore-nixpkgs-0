From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] asterisk: drop 21, 20.18.2 -> 20.21.0, 22.8.2 -> 22.11.0, 23.2.2 -> 23.5.0
Date: Wed, 28 Oct 2026 09:42:52 +0000
Message-ID: <579988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579988
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #577687 to release-26.05.

Fixes #579709 (CVE-2026-57193, LDAP filter injection in `res_config_ldap`, GHSA-r6c2-hwc2-j4mp). Upstream fixed it in 20.20.1, 21.12.3, 22.10.1 and 23.4.1; release-26.05 currently ships 20.18.2, 22.8.2 and 23.2.2, which are all vulnerable. master is already fixed by #577687.

Changes (cherry-picked as-is with `-x`):
- asterisk_20: 20.18.2 -> 20.21.0 (`asterisk-stable`)
- asterisk_22: 22.8.2 -> 22.11.0 (`asterisk`, `asterisk-lts`, `asterisk-ldap`)
- asterisk_23: 23.2.2 -> 23.5.0
- bundled pjproject: 2.15.1 -> 2.17
- asterisk 21 (EOL 2026-10-18) dropped from the version set. On release-26.05 it was never exposed in `all-packages.nix`, so I wouldn't consider this a breaking change. Keeping it would require another pjsip version.

Changelogs:
- https://github.com/asterisk/asterisk/releases/tag/20.21.0
- https://github.com/asterisk/asterisk/releases/tag/22.11.0
- https://github.com/asterisk/asterisk/releases/tag/23.5.0

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579988
base-commit: 91ec4d7d18925d7bf855b85e80929ddc5af7a749
