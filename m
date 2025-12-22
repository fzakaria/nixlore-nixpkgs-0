From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bcachefs-6.19-rc1-1.33.2
Date: Mon, 22 Dec 2025 23:33:37 +0000
Message-ID: <473443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

Rebuild on `master`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix log /nix/store/7nc5yhcjx7bb2dcvqczcqblka8k75ddp-bcachefs-6.19-rc1-1.33.2.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/7nc5yhcjx7bb2dcvqczcqblka8k75ddp-bcachefs-6.19-rc1-1.33.2.drv^*'
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wld2lbmpwn672nplmkw910y7g5h3grmb-bcachefs-tools-1.33.2-dkms
source root is bcachefs-tools-1.33.2-dkms
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2>
make -C /nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/build M=$PWD modules
make[1]: Entering directory '/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/build'
make[2]: Entering directory '/build/bcachefs-tools-1.33.2-dkms'
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/buckets_waiting_for_journal.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/init.o
  CC [M]  src/fs/bcachefs/btree/interior.o
  CC [M]  src/fs/bcachefs/btree/iter.o
  CC [M]  src/fs/bcachefs/btree/journal_overlay.o
src/fs/bcachefs/btree/init.c: In function 'bch2_fs_btree_init':
src/fs/bcachefs/btree/init.c:59:13: error: implicit declaration of function 'mempool_init_kvmalloc_pool'; did you mean 'mempool_init_kmalloc_pool'? [-Wimplicit-function-declaration]
   59 |             mempool_init_kvmalloc_pool(&c->btree.bounce_pool, 1,
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |             mempool_init_kmalloc_pool
make[5]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/scripts/Makefile.build:287: src/fs/bcachefs/btree/init.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/scripts/Makefile.build:556: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/Makefile:2054: .] Error 2
make[2]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/bcachefs-tools-1.33.2-dkms'
make[1]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/build'
make: *** [Makefile:9: default] Error 2
...skipping...
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wld2lbmpwn672nplmkw910y7g5h3grmb-bcachefs-tools-1.33.2-dkms
source root is bcachefs-tools-1.33.2-dkms
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2>
make -C /nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/build M=$PWD modules
make[1]: Entering directory '/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/build'
make[2]: Entering directory '/build/bcachefs-tools-1.33.2-dkms'
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/buckets_waiting_for_journal.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/init.o
  CC [M]  src/fs/bcachefs/btree/interior.o
  CC [M]  src/fs/bcachefs/btree/iter.o
  CC [M]  src/fs/bcachefs/btree/journal_overlay.o
src/fs/bcachefs/btree/init.c: In function 'bch2_fs_btree_init':
src/fs/bcachefs/btree/init.c:59:13: error: implicit declaration of function 'mempool_init_kvmalloc_pool'; did you mean 'mempool_init_kmalloc_pool'? [-Wimplicit-function-declaration]
   59 |             mempool_init_kvmalloc_pool(&c->btree.bounce_pool, 1,
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |             mempool_init_kmalloc_pool
make[5]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/scripts/Makefile.build:287: src/fs/bcachefs/btree/init.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/scripts/Makefile.build:556: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/Makefile:2054: .] Error 2
make[2]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/bcachefs-tools-1.33.2-dkms'
make[1]: *** [/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/4z4r5m85zx8w61d2jn97fylv68sq6grg-linux-6.19-rc1-dev/lib/modules/6.19.0-rc1/build'
make: *** [Makefile:9: default] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251216.a317f67`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yiyu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/yiyu/.guix-home/profile/etc/xdg/nix/nix.conf:/home/yiyu/.guix-profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yiyu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yiyu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/9yvwivklw3cjjp8zixcy778ffsq0gfi2-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473443
