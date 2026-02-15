From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: Periodic hangs due to cachefile write failures with read-only /etc
Date: Sun, 15 Feb 2026 21:05:53 +0000
Message-ID: <490829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490829
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The ZFS kernel module attempts to write to `/etc/zfs/zpool.cache` after various actions. If this fails, it will retry [every 5 minutes](https://github.com/openzfs/zfs/blob/zfs-2.4.0/module/zfs/spa.c#L128-L132). There is no backoff or timeout, so if `/etc/zfs/zpool.cache` is never writable (for example, due to `/etc` being mounted read-only), this failure/retry cycle will continue indefinitely until the pool is exported.

Each failure [triggers a SPA config update](https://github.com/openzfs/zfs/blob/zfs-2.4.0/module/zfs/spa_config.c#L226-L239), which involves rescanning the disks in the system, and is done with the SPA namespace lock held. This can take several tens of seconds, and during this time blocks all other users which need to take the SPA namespace lock (anything that needs to read or modify the list of pools or datasets, such as `zpool list` or `zfs snapshot`).

The solution is to change the zpool `cachefile` property, either to a writable path, or to `none` to entirely disable writing a cache file. However, the `cachefile` property is [not](https://github.com/openzfs/zfs/blob/zfs-2.4.0/module/zfs/spa.c#L953-L956) [persistent](https://github.com/openzfs/zfs/blob/zfs-2.4.0/module/zfs/spa.c#L9929-L9934), so it must be set at import time with `-o cachefile=none`. Currently the ZFS NixOS module provides no way to do this.

Please provide a hook for the user to set this option (or alternatively any zpool option) in the `zpool-import-$POOL.service` systemd services. Possibly this could be made automatic if `/etc` is known to be read only, so users do not need to spend time investigating why ZFS commands appear to randomly hang.

### Steps to reproduce

1. Make `/etc/zfs` read-only (the enclosing directory, not just the cache file, as the module will unlink and recreate it). For example, set:
   ```
   system.etc.overlay = {
     enable = true;
     mutable = false;
   };
   ```
   or use a bind mount.

2. Observe that ZED reports `config_sync` events every 5 minutes (see logs below).
3. Run `zpool iostat 1` and observe that the updates pause every 5 minutes, with the process stuck in D state. `/proc/$PID/stack` will show that it is blocked in the kernel in `spa_namespace_enter()`. This will be more obvious on systems with a large number of disks.
4. Run `zpool set cachefile=none $POOL` and observe that both behaviors are resolved after 5 minutes.

### Expected behaviour

ZFS commands should not hang, and I/O should not be blocked every 5 minutes

### Screenshots

_No response_

### Relevant log output

```console
Feb 15 13:21:57 silver zed[760685]: eid=8105 class=config_sync pool='silver'
Feb 15 13:26:59 silver zed[760845]: eid=8106 class=config_sync pool='silver'
Feb 15 13:32:01 silver zed[761035]: eid=8107 class=config_sync pool='silver'
Feb 15 13:37:03 silver zed[761250]: eid=8108 class=config_sync pool='silver'
Feb 15 13:42:06 silver zed[761390]: eid=8109 class=config_sync pool='silver'
Feb 15 13:47:08 silver zed[761458]: eid=8110 class=config_sync pool='silver'
Feb 15 13:52:10 silver zed[761750]: eid=8111 class=config_sync pool='silver'
Feb 15 13:57:12 silver zed[762064]: eid=8112 class=config_sync pool='silver'
Feb 15 14:02:14 silver zed[762183]: eid=8113 class=config_sync pool='silver'
Feb 15 14:07:16 silver zed[762536]: eid=8114 class=config_sync pool='silver'
Feb 15 14:12:18 silver zed[762797]: eid=8115 class=config_sync pool='silver'
Feb 15 14:17:20 silver zed[763093]: eid=8116 class=config_sync pool='silver'
```

### Additional context

Currently I am working around this issue by patching the kernel module to always disable the cache file at import time (below), but setting the option on the `zpool import` command line is the more flexible solution.
```patch
--- a/module/zfs/spa_misc.c
+++ b/module/zfs/spa_misc.c
@@ -834,7 +834,7 @@ spa_add(const char *name, nvlist_t *config, const char *altroot)
            offsetof(spa_config_dirent_t, scd_link));
 
        dp = kmem_zalloc(sizeof (spa_config_dirent_t), KM_SLEEP);
-       dp->scd_path = altroot ? NULL : spa_strdup(spa_config_path);
+       dp->scd_path = NULL;
        list_insert_head(&spa->spa_config_list, dp);
 
        VERIFY0(nvlist_alloc(&spa->spa_load_info, NV_UNIQUE_NAME, KM_SLEEP));
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.7, NixOS, 25.11 (Xantusia), 25.11.20260125.1cd347b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/9zpnbb6xbnv2yl1f4ss577figjxvsfjv-source`

### Notify maintainers

@adamcstephens @amarshall

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490829
