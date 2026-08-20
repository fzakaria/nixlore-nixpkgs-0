From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd/nspawn: allow unit settings added since systemd 250
Date: Thu, 20 Aug 2026 09:15:42 +0000
Message-ID: <554638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554638
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `systemd.nspawn.<name>.execConfig`, `filesConfig` and `networkConfig` options generate a `.nspawn` unit file, and validate their keys against hand-maintained allowlists in `nixos/modules/system/boot/systemd/nspawn.nix`. Those lists have fallen behind systemd, so five settings that systemd's `.nspawn` parser accepts are rejected at evaluation time with `is not of type 'attribute set of (systemd option)'`. This adds them.

Against `src/nspawn/nspawn-gperf.gperf` at `v261.1`, the version nixpkgs currently builds:

- `[Exec]`: `SuppressSync` (systemd 250), `PrivateUsersDelegate` (260), `RestrictAddressFamilies` (261)
- `[Files]`: `BindUserShell` (258)
- `[Network]`: `NamespacePath` (259)

`SuppressSync` is the one with a concrete caller. It installs a seccomp filter that turns the `@sync` system calls into successful no-ops, which is systemd's own answer to a container's `sync()` reaching the host page cache rather than the container's own filesystems, since `sync()` is not namespaced. systemd has accepted the setting in a `.nspawn` file since v250; only the NixOS option could not reach it.

`SuppressSync` takes a boolean and gets an `assertValueOneOf` like the other boolean keys in the same section. The remaining four take a number, a list or a path, so they get no value assertion.

The diff was also run in the other direction: every key currently in the three lists is still accepted by systemd 261.1, so nothing needs removing.

Verified by setting each key through `nixos/lib/eval-config.nix`: all five are rejected before the change and accepted after, and the generated `.nspawn` file contains the expected `Key=Value` lines. An unknown key and an out-of-range `SuppressSync` are still rejected.

Assisted-by: Claude:claude-opus-5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554638
base-commit: 8562b6b98617333e9c0ed788408fca30cd3cbf50
