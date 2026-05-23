From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: mount units cannot unmount fuse systems on user bus
Date: Sat, 23 May 2026 12:32:11 +0000
Message-ID: <523343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523343
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the exact issue as described here: https://github.com/systemd/systemd/issues/19809

This issue has been fixed in upstream systemd (actually in util-linux: https://github.com/systemd/systemd/issues/17788#issuecomment-736942115) but the issue persists only on NixOS.

The cause is simple:
- systemd's mount unit's code hardcodes the path to the `umount` executable to `/usr/bin/umount` (https://github.com/systemd/systemd/blob/4d18eac5a99dbc8198f25cde9175e66f27e92cbc/meson.build#L623)
-  and nixpkgs overrides it to `${lib.getOutput "mount" util-linux}/bin/umount` (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/systemd/default.nix#L437).
- `/usr/bin/umount` is supposed to have the `suid` bit set but nix store path don't.

The solution: use `/run/wrappers/bin/umount`.

I'll post a corresponding PR.

@flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp @balsoft @infinisil @pyrox0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523343
