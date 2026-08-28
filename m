From: "mrsinham" <mrsinham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Fri, 28 Aug 2026 14:58:54 +0000
Message-ID: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418
X-GitHub-Login: mrsinham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two defects in deskflow's Wayland clipboard backend (`WlClipboard`, which spawns `wl-copy`/`wl-paste`) make a long-running server degrade and eventually break:

1. **Leaked listening socket into wl-copy** — sockets created by `ArchNetworkBSD` lack `FD_CLOEXEC`. `wl-copy` daemonizes and outlives deskflow, keeping the port (default 24800) bound: every restart then fails with `cannot bind address: Address already in use` while no deskflow process is running, and only `kill -9` of the orphaned `wl-copy` processes frees it.
2. **fd/zombie leak on every clipboard write** — `WlClipboard::add()`/`empty()` allocate a heap `QProcess` per write and never destroy it (the `finished` handler only removes it from a list, and no Qt event loop runs on that thread so `finished()` is never even delivered). Each write leaks 3 pipe fds + 1 forkfd and leaves a `wl-copy <defunct>` zombie. The server hits EMFILE (default 1024 fds) after a couple of days of regular use, printing `QProcess: Cannot create pipe (Too many open files)` — and restarting it then trips defect 1.

Measured on a live server (deskflow 1.25.0 under Hyprland, PC↔Mac sharing): 3 clipboard syncs = +48 pipe fds, +16 zombies unpatched; flat with these patches. `QProcess::startDetached()` creates no channels and needs no reaping, and matches the stack-allocated `QProcess` pattern the read paths of the same file already use.

### Why not upstream first

The wl-clipboard backend was removed entirely on deskflow master (deskflow/deskflow@df3746777, PR deskflow/deskflow#9431, targeting 1.27) in favor of a portal-only implementation (currently implemented by Mutter/KWin only). The zombie leak was reported as deskflow/deskflow#9660 and closed as duplicate without a targeted fix, and there is no 1.25/1.26 maintenance branch — so these fixes have no upstream landing branch, while the 1.26.0 that nixpkgs ships still contains the affected backend. The defects were diagnosed and measured on 1.25.0; both patches apply cleanly to v1.25.0 and v1.26.0 (`WlClipboard.cpp` is identical between the two tags). Both patch headers say to drop them when the backend disappears (1.27+); the WlClipboard patch will then fail loudly at build time rather than silently.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. — `nixpkgs-review rev HEAD` against current master: 1 package built (`deskflow`), no reverse dependencies affected.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` — the patched server runs in daily production use (PC↔Mac keyboard/mouse + clipboard sharing under Hyprland); upstream's unit test suite also runs in `checkPhase`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure** (per the [automation/AI policy]): the diagnosis, the patches, and this summary were drafted with the assistance of Claude Code (model `claude-fable-5`); the commit carries the corresponding `Assisted-by:` trailer. I reviewed the patches, built the package locally, and run the patched builds in daily use; measurements quoted above were taken on my machines.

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

cc @flacks

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557418
base-commit: f0650f0978808d772cc88413962ea603039b3591
