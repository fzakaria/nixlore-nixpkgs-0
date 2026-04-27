From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS test disk timeout, kernel panic
Date: Mon, 27 Apr 2026 20:28:32 +0000
Message-ID: <514181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514181
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs commit 5620d245adf03c58b74f803031ba2a85d204db31 causes the [`dev-disk-by-label-nixos.device` service on the NixOS test VM to not start, causing a kernel panic](https://gitlab.com/engmark/root/-/jobs/14110068512). Bisecting:
```console
❯ git bisect start 0726a0ecb6d4e08f6adced58726b95db924cef57 4c1018dae018162ec878d42fec712642d214fdfa
Bisecting: 4073 revisions left to test after this (roughly 12 steps)
[4a9d25e66358a773d2b0a5af6c953cf7633cfeb7] {,fcitx5-}openbangla-keyboard: migrate to by-name, preserve overrides (#508973)
❯ git bisect run nix build --override-input nixpkgs-unstable . ~/my\ projects/root/modules/nixos/tests#checks.x86_64-linux.sshServerAudit
[omitted start of log]
5620d245adf03c58b74f803031ba2a85d204db31 is the first bad commit
commit 5620d245adf03c58b74f803031ba2a85d204db31
Author: Will Fancher <elvishjerricco@gmail.com>
Date:   2025-08-15 15:43:01 -0400

    nixos/systemd-stage-1: Enable by default

 .../manual/administration/boot-problems.section.md | 84 +++++++++++++---------
 .../installing-from-other-distro.section.md        |  9 ++-
 nixos/doc/manual/redirects.json                    |  3 +
 nixos/doc/manual/release-notes/rl-2605.section.md  | 10 +++
 nixos/modules/system/boot/stage-1.nix              |  4 ++
 nixos/modules/system/boot/systemd/initrd.nix       | 84 +++++++++++++---------
 nixos/release-combined.nix                         | 20 ++++++
 7 files changed, 143 insertions(+), 71 deletions(-)
bisect found first bad commit
```
@ElvishJerricco @tfc

## System info

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514181
