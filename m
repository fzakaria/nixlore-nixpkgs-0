From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] app2unit: fix missing runtime dependency
Date: Fri, 23 Jan 2026 22:27:54 +0000
Message-ID: <483200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483200
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime dependency of xdg-terminal-exec is missing from app2unit. This PR replaces `xdg-terminal-exec` with the nix store path of the xdg-terminal-exec executable. This makes it possible to run terminal applications with app2unit without having to install xdg-terminal-exec as well.

Currently this command fails with exit code 1:
```
$ nix shell -i -k LANG -k HOME \
    .#bash .#app2unit .#htop .#which .#toybox \
    --command bash -c 'app2unit -- \
        "$(which htop | xargs dirname)/../share/applications/htop.desktop"'
Terminal launch requested but 'xdg-terminal-exec' is unavailable!
```
With the changes of the PR the above command will fail with exit code 127 instead:
```
/nix/store/j38q7z3rbj92pfxzprsay028487jxay5-app2unit-1.2.1/bin/app2unit: 2099: exec: systemd-run: not found
```
At which point it is probably okay to assume that systemd is installed for a program that only works with systemd.

If I additionally add systemd and the required env variables then `xdg-terminal-exec` will have some issues:
```
$ nix shell -i -k LANG -k HOME -k DBUS_SESSION_BUS_ADDRESS -k XDG_RUNTIME_DIR \   
    .#bash .#app2unit .#htop .#which .#toybox .#systemd \
    --command bash -c 'app2unit -- \
        "$(which htop | xargs dirname)/../share/applications/htop.desktop"'
/nix/store/ghv368xc0jihqgxkvh9z8j48xl48g1w6-xdg-terminal-exec-0.14.1/bin/.xdg-terminal-exec-wrapped: 1129: tr: not found
```
Is it okay for those packages to assume that `systemd` and `tr` is installed or should those be patched as well?

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/483200
base-commit: 28528e01b00d737528b90d0ccb9cd468290fdc36
