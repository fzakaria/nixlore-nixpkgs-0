From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/yggdrasil-jumper: default yggdrasilctl_query_delay to 5s
Date: Thu, 03 Dec 2026 07:04:46 +0000
Message-ID: <596933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596933
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yggdrasil 0.5.15 caps admin reads at 10s. yggdrasil-jumper `yggdrasilctl_query_delay` (10s default) now races that deadline, so the watcher exits with `Broken pipe (os error 32)` and `--reconnect` just loops.

Fix: set default `yggdrasilctl_query_delay` to 5s in the yggdrasil-jumper nixos module.

Tested with my multi-node yggdrasil and yggdrasil-jumper setup.

Refs:
- Upstream fix PR: https://github.com/one-d-wide/yggdrasil-jumper/pull/9
- OpenWRT issue report and confirmed 5s workaround: https://github.com/openwrt/packages/issues/31258
- Yggdrasil changelog: https://github.com/yggdrasil-network/yggdrasil-go/blob/v0.5.15/CHANGELOG.md#0515---2026-10-24
- Yggdrasil commit line: https://github.com/yggdrasil-network/yggdrasil-go/blob/73ebc63286f1e5942ac684e5a69998bc2659e915/src/admin/admin.go#L324

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596933
base-commit: 71665dcd2d84ebe76d6f29cacccca6ffbf197d95
