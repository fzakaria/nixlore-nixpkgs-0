From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fuse: add umount.fuse helper script
Date: Mon, 25 May 2026 15:56:42 +0000
Message-ID: <524072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524072
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #523343

The umount syscall needs root privileges to work,
even for fuse and user mounts. This privilege is
usually granted throught the SUID bit on the
umount binary.

In the case of NixOS, systemd calls the umount
binary directly from the nix store which doesn't
have the SUID bit (contrary to the one from the system environment in `/run/wrappers/bin/`).

This means systemd user mount units fail to desactivate.

Fortunatly, umount tries to call `umount helpers` which allows us to then call `/run/wrappers/bin/fusermount3` which has the SUID bit.

This won't help with systemd user mount unit referencing fstab user mounts as those would still require a SUID enabled `umount` like regular distros.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524072
base-commit: 6a5edd36608e9a9856723657c5da6ae159db8e25
