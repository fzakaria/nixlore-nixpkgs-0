From: "etrobert" <etrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/resolvconf: don't restart nsncd on resolv.conf changes
Date: Mon, 14 Sep 2026 07:44:13 +0000
Message-ID: <563122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563122
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libc_restart` in resolvconf.conf restarts nscd on every resolv.conf write to flush glibc nscd's hosts cache. nsncd (the default since 23.05) has no cache and glibc reloads resolv.conf itself, so with nsncd the hook only bounces the daemon once per interface per activation — enough to hit `StartLimitBurst` on a host with a few interfaces, after which `DynamicUser` services fail to resolve their own user (nss-systemd is only reachable via nscd). This gates the hook on `!services.nscd.enableNsncd`, mirroring `restartTriggers` in `nixos/nscd`. The hook was removed outright once in #42569 and reverted in 09cbfea2ed because glibc nscd does need it; this keeps that path unchanged.

Verified by evaluating `environment.etc."resolvconf.conf".text` with `enableNsncd` true (line absent) and false (line present).

Drafted with Claude Code (Claude Opus 5); reviewed and tested by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563122
base-commit: 6542da2d5e85fa16675a59b79d004a712fb9f6a5
