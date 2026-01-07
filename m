From: "Hyffer" <Hyffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: tmpfs-overlay feature not working
Date: Wed, 07 Jan 2026 07:12:49 +0000
Message-ID: <477619.c3717612391@nixpkgs.nixlore.dev>
In-Reply-To: <477619@nixpkgs.nixlore.dev>
References: <477619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477619#issuecomment-3717612391
X-GitHub-Login: Hyffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Thanks! The problem solved.

Tested on:
- nixpkgs.url = "github:adamcstephens/nixpkgs/push-lwrsmllyowqk"; 'github:adamcstephens/nixpkgs/b0547b964dc7833701d0af9c042b7205ac93e6aa?narHash=sha256-8Vwb9aHaAC4lnzNVjRWs/aVbY%2BfZMawu6515gJp9GsM%3D' (2026-01-07)

  - /nix/store/pwi2l7s9kl45arswbrm17kpvd5i96zyp-incus-client-6.20.0/bin/incus
  - /nix/store/lh581knlx04kffvcgysybnh35a2rrs6g-incus-6.20.0/bin/incusd

lxc.conf:
```
lxc.mount.entry = none proc tmpfs size=52428800,defaults 0 0
lxc.mount.entry = none proc/upper invalid defaults,create=dir,optional 0 0
lxc.mount.entry = none proc/work invalid defaults,create=dir,optional 0 0
lxc.mount.entry = none sys overlay userxattr,lowerdir=/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/etc,upperdir=/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/upper,workdir=/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/work 0 0
lxc.mount.entry = /nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc etc none move 0 0
lxc.mount.entry = /nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/sys etc none move 0 0
```

findmnt in container:
```
└─/etc                              none                                                                                                          tmpfs      rw,relatime,size=51200k,uid=1000000,gid=1000000
  └─/etc                            none                                                                                                          overlay    rw,relatime,lowerdir=/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/etc,upperdir=/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/upper,workdir=/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/work,redirect_dir=nofollow,uuid=on,userxattr
```

---
lxc start trace:
Previous error:
```
lxc c1 20260107061834.620 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising defaults
lxc c1 20260107061834.620 DEBUG    conf - ../src/lxc/conf.c:mount_entry:2271 - Mounted "none" on "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/proc" with filesystem type "tmpfs"
lxc c1 20260107061834.620 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising defaults
lxc c1 20260107061834.653 ERROR    utils - ../src/lxc/utils.c:safe_mount:1334 - No such device - Failed to mount "none" onto "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/proc/upper"
lxc c1 20260107061834.654 INFO     conf - ../src/lxc/conf.c:mount_entry:2199 - No such device - Failed to mount "none" on "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/proc/upper" (optional)
lxc c1 20260107061834.654 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising defaults
lxc c1 20260107061834.661 ERROR    utils - ../src/lxc/utils.c:safe_mount:1334 - No such device - Failed to mount "none" onto "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/proc/work"
lxc c1 20260107061834.661 INFO     conf - ../src/lxc/conf.c:mount_entry:2199 - No such device - Failed to mount "none" on "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/proc/work" (optional)
lxc c1 20260107061834.662 ERROR    utils - ../src/lxc/utils.c:safe_mount:1334 - No such file or directory - Failed to mount "none" onto "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/sys"
lxc c1 20260107061834.662 ERROR    conf - ../src/lxc/conf.c:mount_entry:2202 - No such file or directory - Failed to mount "none" on "/nix/store/m25jfcwkcp16hwlq5dx5mgk57hq8j1g9-lxc-6.0.5/lib/lxc/rootfs/sys"
lxc c1 20260107061834.662 ERROR    conf - ../src/lxc/conf.c:lxc_setup:3908 - Failed to setup mount entries
lxc c1 20260107061834.662 ERROR    start - ../src/lxc/start.c:do_start:1273 - Failed to setup container "c1"
lxc c1 20260107061834.662 TRACE    sync - ../src/lxc/sync.c:lxc_sync_wake_parent:104 - Child waking parent with sequence error
lxc c1 20260107061834.662 ERROR    sync - ../src/lxc/sync.c:sync_wait:34 - An error occurred in another process (expected sequence number 3)
```

Now mount successfully and container starts:
```
lxc c1 20260107065808.636 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising defaults
lxc c1 20260107065808.636 DEBUG    conf - ../src/lxc/conf.c:mount_entry:2271 - Mounted "none" on "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc" with filesystem type "tmpfs"
lxc c1 20260107065808.636 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising defaults
lxc c1 20260107065808.641 ERROR    utils - ../src/lxc/utils.c:safe_mount:1334 - No such device - Failed to mount "none" onto "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/upper"
lxc c1 20260107065808.641 INFO     conf - ../src/lxc/conf.c:mount_entry:2199 - No such device - Failed to mount "none" on "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/upper" (optional)
lxc c1 20260107065808.641 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising defaults
lxc c1 20260107065808.642 ERROR    utils - ../src/lxc/utils.c:safe_mount:1334 - No such device - Failed to mount "none" onto "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/work"
lxc c1 20260107065808.642 INFO     conf - ../src/lxc/conf.c:mount_entry:2199 - No such device - Failed to mount "none" on "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc/work" (optional)
lxc c1 20260107065808.642 DEBUG    conf - ../src/lxc/conf.c:mount_entry:2271 - Mounted "none" on "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/sys" with filesystem type "overlay"
lxc c1 20260107065808.642 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising move
lxc c1 20260107065808.642 DEBUG    conf - ../src/lxc/conf.c:mount_entry:2271 - Mounted "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/proc" on "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/etc" with filesystem type "none"
lxc c1 20260107065808.642 TRACE    conf - ../src/lxc/conf.c:parse_vfs_attr:2078 - Raising move
lxc c1 20260107065808.642 DEBUG    conf - ../src/lxc/conf.c:mount_entry:2271 - Mounted "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/sys" on "/nix/store/8m8pqdafrmi84lh0srjlimdsq9xrzsdr-lxc-6.0.5/lib/lxc/rootfs/etc" with filesystem type "none"
```
