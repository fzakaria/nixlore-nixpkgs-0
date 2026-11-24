From: "c4lliope" <c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lemonade: drop maintainerless package.
Date: Tue, 24 Nov 2026 00:01:18 +0000
Message-ID: <592331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592331
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lemonade package is based on [lemonade-command/lemonade](https://github.com/lemonade-command/lemonade), which had its [last change in 2022](https://github.com/lemonade-command/lemonade/commits/master/).

Here are [the changes to the nix package](https://github.com/NixOS/nixpkgs/blame/master/pkgs/by-name/le/lemonade/package.nix) - mainly marked as `treewide`, and only one change (last month) specific to lemonade to repair an invalid version string.

The lemonade codebase has had [an open issue to discuss maintainer succession](https://github.com/lemonade-command/lemonade/issues/25). This has a couple of committed users, though the energy has steadily declined and there is no action since last summer.

Meanwhile, [this Lemonade](https://lemonade-server.ai/), backed by real engineering at AMD, [has been trying to get recognition from `nixpkgs`](https://github.com/NixOS/nixpkgs/pull/498314). They are one of the groups behind [the push to upgrade ROCm](https://github.com/NixOS/nixpkgs/pull/579527). We'd sure be glad for a simple package name when these changes merge - they'd keep us from [rolling our own shady flakes](https://github.com/noamsto/nix-amd-ai). This may require another release cycle, so deprecating or removing this package now is good practice in preparation.

- - -

Looking for direction - does this need to be deprecated before removal? Can we proceed with this now or is there a formal process?

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592331
base-commit: b25594d191fbfc0c42b2f128817a07c9ad9d1347
