From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Tue, 02 Jun 2026 12:43:43 +0000
Message-ID: <524389.c4602488355@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4602488355
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have observed this on mutiple machines with latest 26.05 ([b51242d7d43689db2f3be91bd05d5b24fbb469c4](https://github.com/NixOS/nixpkgs/commit/b51242d7d43689db2f3be91bd05d5b24fbb469c4)).
All affected systems declare encrypted swap via disko.

Based on the journal timestamps it really seems to be an ordering issue and/or an issue with communication of success:
```
Jun 02 xx:06:23 lab-01 systemd-sysroot-fstab-check[1803]: Requesting swap.target/start/replace...
Jun 02 xx:06:26 lab-01 systemd[1]: Expecting device /dev/mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap...
Jun 02 xx:06:26 lab-01 mkswap-dev-disk-byx2dpartlabel-diskx2dssdx2dswap-start[2378]: [warning on default settings]
Jun 02 xx:06:26 lab-01 systemd[1]: Starting Initialisation of swap device /dev/disk/by-partlabel/disk-ssd-swap...
Jun 02 xx:06:27 lab-01 mkswap-dev-disk-byx2dpartlabel-diskx2dssdx2dswap-start[2541]: [swap created, size]
```
`udevadm info ...`:
```
P: /devices/virtual/block/dm-2
M: dm-2
R: 2
J: b254:2
U: block
T: disk
D: b 254:2
N: dm-2
L: 0
S: disk/by-id/dm-uuid-CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
S: mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap
S: disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
S: disk/by-diskseq/15
Q: 15
E: DEVPATH=/devices/virtual/block/dm-2
E: DEVNAME=/dev/dm-2
E: DEVTYPE=disk
E: DISKSEQ=15
E: MAJOR=254
E: MINOR=2
E: SUBSYSTEM=block
E: USEC_INITIALIZED=43287144
E: PATH=/nix/store/dq9x0vlbv9ywz9zlnlxc27xrgvnn49rz-udev-path/bin:/nix/store/dq9x0vlbv9ywz9zlnlxc27xrgvnn49rz-udev-path/sbin
E: DM_UDEV_DISABLE_LIBRARY_FALLBACK_FLAG=1
E: DM_UDEV_PRIMARY_SOURCE_FLAG=1
E: DM_ACTIVATION=1
E: DM_NAME=dev-disk-byx2dpartlabel-diskx2dssdx2dswap
E: DM_UUID=CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
E: DM_UDEV_RULES_VSN=3
E: ID_BLOCK_SUBSYSTEM=dm
E: SYSTEMD_READY=0
E: DEVLINKS=/dev/disk/by-id/dm-uuid-CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap>
E: TAGS=:systemd:
E: CURRENT_TAGS=:systemd:
```
changes by `udevadm trigger`
```
10c10,11
< S: disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
---
> S: disk/by-diskseq/15
> S: disk/by-uuid/bd0ec1e8-8b21-45fb-bc07-860dbe84d73d
13c14
< S: disk/by-diskseq/15
---
> S: disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
26c27
< E: DM_ACTIVATION=1
---
> E: DM_UDEV_RULES_VSN=3
29c30,37
< E: DM_UDEV_RULES_VSN=3
---
> E: ID_FS_BLOCKSIZE=4096
> E: ID_FS_SIZE=25769799680
> E: ID_FS_LASTBLOCK=6291456
> E: ID_FS_UUID=bd0ec1e8-8b21-45fb-bc07-860dbe84d73d
> E: ID_FS_UUID_ENC=bd0ec1e8-8b21-45fb-bc07-860dbe84d73d
> E: ID_FS_VERSION=1
> E: ID_FS_TYPE=swap
> E: ID_FS_USAGE=other
31,32c39
< E: SYSTEMD_READY=0
< E: DEVLINKS=/dev/disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-id/dm-uuid-CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-diskseq/15
---
> E: DEVLINKS=/dev/disk/by-diskseq/15 /dev/disk/by-uuid/bd0ec1e8-8b21-45fb-bc07-860dbe84d73d /dev/mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-id/dm-uuid-CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
```
further changes by `udevadm settle`
```
10,11d9
< S: disk/by-diskseq/15
< S: disk/by-uuid/bd0ec1e8-8b21-45fb-bc07-860dbe84d73d
12a11
> S: disk/by-diskseq/15
13a13
> S: disk/by-uuid/bd0ec1e8-8b21-45fb-bc07-860dbe84d73d
39c39
< E: DEVLINKS=/dev/disk/by-diskseq/15 /dev/disk/by-uuid/bd0ec1e8-8b21-45fb-bc07-860dbe84d73d /dev/mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-id/dm-uuid-CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
---
> E: DEVLINKS=/dev/mapper/dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-diskseq/15 /dev/disk/by-id/dm-uuid-CRYPT-PLAIN-dev-disk-byx2dpartlabel-diskx2dssdx2dswap /dev/disk/by-uuid/bd0ec1e8-8b21-45fb-bc07-860dbe84d73d /dev/disk/by-id/dm-name-dev-disk-byx2dpartlabel-diskx2dssdx2dswap
```
a subsequent `sudo swapon -a` worked:
```
NAME      TYPE      SIZE USED PRIO
/dev/dm-2 partition  24G   0B   -2
```
