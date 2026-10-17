From: "severindupouy" <severindupouy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kanata-config-aekeynox: init at 0.4.0, replacing arsenik
Date: Sat, 17 Oct 2026 20:46:06 +0000
Message-ID: <575397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575397
X-GitHub-Login: severindupouy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Kanata implementation of the Arsenik keymap moved from `OneDeadKey/arsenik` to `OneDeadKey/kanata-config-aekeynox`, and its config files were restructured. The current package and module are stuck on 0.2.0 and the module assembles files that no longer exist upstream.

- `arsenik` is renamed to `kanata-config-aekeynox`, with `arsenik` kept as a `warnAlias`. The full name keeps it distinct from the other Ækeynox implementations (`qmk-config-aekeynox`, `zmk-config-aekeynox`, a planned `keyd-config-aekeynox`).
- `services.arsenik` is replaced by `services.kanata-config-aekeynox`. One option per section of upstream's [`kanata.kbd`](https://github.com/OneDeadKey/kanata-config-aekeynox/blob/main/kanata.kbd); enum values are the upstream file names, descriptions are upstream's comments, defaults match `kanata.kbd`.
- Every former `services.arsenik.*` option fails evaluation with a message pointing to the new module: the new defaults would otherwise change users' layout silently.
- The module emits `TAPPING_TERM`/`HOLDING_TERM`/`QUICK_TAP`, the Linux homerow-mod variables and `process-unmapped-keys` itself. Upstream's `defcfg/settings.kbd` carries its own `defcfg`; kanata allows only one, and `services.kanata` already generates it.

Upstream issue: https://github.com/OneDeadKey/kanata-config-aekeynox/issues/55

Testing: the generated config builds for 11 combinations covering every enum value, each passing `kanata --check` (`services.kanata`'s `checkPhase`). Setting former `services.arsenik.*` options fails with the removal message.

Prepared with Claude Code (Claude Opus 5.5), reviewed and tested by me.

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
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575397
base-commit: 7cfb6a9166ffeecdfe3b7a50be483a27971cdf0b
