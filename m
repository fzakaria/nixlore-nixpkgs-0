From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No e2fsprogs in ISO image
Date: Fri, 01 May 2026 17:51:03 +0000
Message-ID: <515555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515555
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 5620d245adf03c58b74f803031ba2a85d204db31 (https://github.com/NixOS/nixpkgs/pull/435781), e2fsprogs (containing things like `fsck.ext4`) is not installed in the default minimal ISO image. (Please investigate the root cause, there might be more things missing!)

```shellsession
nixpkgs/nixos $ ls $(nix-build -A config.system.path -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix)/bin/fsck.*
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.btrfs
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.cramfs
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.f2fs
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.fat
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.minix
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.msdos
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.vfat
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.xfs
/nix/store/i56mfqjh5chdi6k1x9r2krfk39kmw76f-system-path/bin/fsck.zfs
```

cc @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515555
