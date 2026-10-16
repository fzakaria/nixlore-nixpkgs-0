From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/etc: replace symlinks to directories atomically
Date: Fri, 16 Oct 2026 19:22:15 +0000
Message-ID: <574946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574946
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setup-etc.pl` deletes and re-creates `/etc/zoneinfo` on every switch. In that gap PID 1 can fall back to UTC and fire calendar timers early.

## Problem

`if (-l $_ && -d $target)` uses `-d`, which follows symlinks. So for `/etc/zoneinfo` (a symlink to `/etc/static/zoneinfo`), and every other symlink to a directory (`dbus-1`, `fonts`, `kbd`, `terminfo`, ...), activation `rmtree`s the existing link and only then lets `atomicSymlink` create it again. `/etc/localtime` points to `/etc/zoneinfo/<zone>` and dangles for that window.

Activation also re-creates `/etc/localtime`, so PID 1 gets an inotify event, calls `tzset()`, and recomputes every timer. If that lands in the window, glibc falls back to UTC. A daily `02:00` timer that last ran at 02:00 CEST (00:00 UTC) then gets 02:00 UTC *today* as its next elapse. That time has already passed, so the timer fires in the middle of the switch.

On a server running systemd 261.3 this started daily backup timers on roughly one in ten switches.

## Fix

`rename(2)` replaces a symlink no matter what it points to, so only remove real directories. A real directory turning into a symlink still goes through the existing `isStatic` handling.

## Testing

`nixosTests.etc.test-etc-vm` now activates `/etc` a second time with an inotify watch and fails if a symlink to a directory is deleted. It fails without the fix (`/etc/dirlink was removed during activation`) and passes with it.

Throwaway NixOS VM tests, not included here:

- `inotifywait -m -e delete,moved_to /etc` during `switch-to-configuration test`: without the patch you see `DELETE zoneinfo` followed by `MOVED_TO zoneinfo`; with it, only `MOVED_TO zoneinfo`.
- 14 `Persistent=true` daily timers with stamps seeded as already run today: relinking `/etc/localtime` alone fires 0 of 14; relinking it while `/etc/zoneinfo` is missing fires 14 of 14. Unpatched `switch-to-configuration test` fired 9 of 14, then 2 of 14 on a rerun (it's a race).
- The patched script is running on my x86_64-linux server; switches no longer start timers.

I investigated this and drafted the patch and this description with oh-my-pi (Claude Opus 5.5), then reviewed the reproduction, the diff and this text myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    On aarch64-darwin, the only rebuilds are `darwin.linux-builder`, `darwin.linux-builder-vz` and `darwin.linux-builder-x86_64`, which embed a NixOS system. They failed only because the reviewing Mac has no Linux remote builder (`a 'aarch64-linux' ... is required to build`); on master they come from the binary cache.
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574946
base-commit: 4a1dbb021a9a56576a423d4fccc6fb02b424e754
