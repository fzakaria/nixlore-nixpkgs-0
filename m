From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/lemurs: fix keyboard and mouse input in X sessions
Date: Tue, 29 Sep 2026 21:06:37 +0000
Message-ID: <568385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568385
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #435517

X sessions started by lemurs had no keyboard or mouse input.

lemurs was configured to start the bare `X` binary, so X never received `-config` with the NixOS-generated `xserver.conf`. That config defines the `ModulePath`; without it, X only searches `xorg-server` itself and loads no input drivers (e.g.  libinput). This affects every X session (xfce, icewm, leftwm, marswm, …), which matches the reports in the issue and the  observations in #329496.

Changes:
- `nixos/lemurs`: start X through an `xserver-wrapper` passing `services.xserver.displayManager.xserverArgs`, the same approach ly and sddm use. `-terminate` is removed from the args: short-lived X clients run by the session setup (e.g. `xrdb`) would otherwise make X exit before the session connects (icewm fails with `Can't open display: :1`).
- `nixos/tests/lemurs`: the xorg tests only checked that icewm is running, which also passed while input was broken. They now check that `xinput` lists a real keyboard and pointer, and that key presses reach the session (Ctrl+Esc → Enter in the icewm menu starts xterm). `lemurs-xorg` fails without the module fix and passes with it.

This was debugged and written with the help of Claude Code (Claude Opus 5.5). I reviewed the changes and verified them manually in a VM, as well as with the NixOS tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568385
base-commit: 708588c1742662a36a021ebeea20e2b9f4fec434
