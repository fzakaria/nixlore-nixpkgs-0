From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/hadoop, nixos/subsonic: add util-linux to service path
Date: Mon, 28 Sep 2026 20:26:37 +0000
Message-ID: <568006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568006
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two NixOS services call util-linux commands from `preStart`, but util-linux isn't on their PATH (the default service `path` is coreutils, findutils, gnugrep, gnused and systemd; `/run/wrappers/bin` isn't on it either):

- `yarn-nodemanager`: `umount /run/wrappers/yarn-nodemanager/cgroup/cpu || true`. `|| true` hides the command-not-found, so the cgroup mount is never cleaned up before `rm -rf`. Adds `pkgs.util-linux` to the unit's `path`.
- `subsonic`: `logger` in the `/var/subsonic` → `cfg.home` migration. With `set -e` the missing command aborts preStart on legacy installs. The module already calls every tool by store path, so this uses `${pkgs.util-linux}/bin/logger`.

Verified by evaluating a NixOS configuration with both modules against current nixos-unstable: util-linux is on the yarn-nodemanager unit's `PATH`, and subsonic's preStart calls `util-linux-*/bin/logger`.

Found with an undeclared-command lint I'm writing for statix ([onnimonni/statix](https://github.com/onnimonni/statix/tree/devenv)). AI disclosure: the changes, commit messages and this description were drafted with Claude Code (Claude Opus 5.5); commits carry `Assisted-by` trailers. Draft until I've reviewed them.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

https://claude.ai/code/session_01NFjjzzesiZ517TYSeSM533

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568006
base-commit: 20ed14a09e397116078e9ab45dc2aaceed7768f9
