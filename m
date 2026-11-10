From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openbsd.mkDerivation: merge package meta instead of replacing it
Date: Tue, 10 Nov 2026 21:09:28 +0000
Message-ID: <586405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586405
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347

Hydra build: https://hydra.nixos.org/build/352438244

Cause: Packages in `openbsd.*` that set their own `meta` (e.g. `meta.mainProgram`) replaced the default `meta` of `openbsd.mkDerivation` instead of merging into it, so they lost `platforms = lib.platforms.openbsd` and Hydra tried to build them with the Linux toolchain (`login_cap.h`, `net/if_dl.h`, `db.h`, … not found). `freebsd.mkDerivation` already merges `attrs.meta`.

Fix: Merge `attrs.meta` into the default `meta`. `openbsd.{cap_mkdb,mount,pfctl,su,sysctl}` are no longer available on Linux, while the cross build (`pkgsCross.x86_64-openbsd.openbsd.su`) still evaluates. `openbsd.makefs` sets `platforms.all` on purpose and still fails on Linux (`util.h`); that is not touched here.

Tested: `nix-instantiate` of `openbsd.{cap_mkdb,mount,pfctl,su,sysctl}` (now `availableOn` x86_64-linux = false) and `pkgsCross.x86_64-openbsd.openbsd.su` (still evaluates); no build on Linux possible by design

AI disclosure: the fix and this description were drafted with Claude Code (claude-sonnet-5-5). I reviewed the diff and the test results myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586405
base-commit: c2a25b1b1a69ed1a23f20a49e3bf77b57720bb2a
