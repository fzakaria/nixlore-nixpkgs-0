From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.3.5 -> 2.4.0
Date: Tue, 03 Feb 2026 08:52:41 +0000
Message-ID: <485460.c3839960795@nixpkgs.nixlore.dev>
In-Reply-To: <485460@nixpkgs.nixlore.dev>
References: <485460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485460#issuecomment-3839960795
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dotlambda,
Is it expected that `python312Packages.py-libzfs` build is broken since this PR ?

build log
```

Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lz3lqzija4mw96dcygsjvhqgfx81nbrj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/sources.list"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/xgd8n4vqyks9iqmvzlzlywvgs8yxh5va-fix-compilation-on-gcc-14.patch
patching file libzfs.pyx
Hunk #1 succeeded at 3036 (offset 141 lines).
patching file nvpair.pxi
patching file pxd/libzfs.pxd
patching file pxd/nvpair.pxd
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
configure flags: --prefix=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1 --bindir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/bin --sbindir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/sbin --includedir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/include --mandir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/share/man --infodir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/share/info --docdir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/share/doc/py-libzfs --libdir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/lib --libexecdir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/libexec --localedir=/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/share/locale
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed

-----------------------------------
   RUNNING TESTS ON zfs.h HEADER
-----------------------------------
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/types.h... (cached) yes
checking for sys/fs/zfs.h... yes
checking for ZFS_MAX_DATASET_NAME_LEN defined in sys/fs/zfs.h... yes
configure: Checking existence of special classes in zfs header by verifying ZPOOL_CONFIG_ALLOCATION_BIAS existence
checking for ZPOOL_CONFIG_ALLOCATION_BIAS defined in sys/fs/zfs.h... yes
configure: Checking signature of zfs_prop_valid_for_type in zfs header
configure: 3 PARAMS
configure: Checking existence of VDEV_AUX_ASHIFT_TOO_BIG enum in zfs header
configure: OK
configure: Checking existence of zpool_errata_t
configure: OK
configure: Checking typedef pool_scrub_cmt_t in zfs header
configure: OK
configure: Verifying existence of zpool_rewind_policy_t
configure: NOT FOUND
configure: Verifying existence of zpool_load_policy_t
configure: OK

----------------------------------------
   RUNNING TESTS ON libzutil.h HEADER
----------------------------------------
checking for libzutil.h... yes
configure: OK
configure: Checking existence of zpool_read_label in libzutil.h header
configure: OK
configure: Checking existence of zpool_search_import in libzutil.h header
configure: OK

--------------------------------------
   RUNNING TESTS ON libzfs.h HEADER
--------------------------------------
checking for libzfs.h... yes
configure: Checking zpool_vdev_attach parameters
configure: 6 params
configure: Checking for existence of zfs_foreach_mountpoint
configure: OK
configure: Checking function signature zvol_volsize_to_reservation
configure: 3 PARAMS
configure: Checking existence of zpool_search_import in libzfs.h header
configure: NOT FOUND
configure: Checking existence of zpool_events_next in libzfs.h header
configure: OK
configure: Checking existence of zpool_read_label with 2 params in libzfs.h header
configure: NOT FOUND
configure: Checking existence of zpool_read_label with 3 params in libzfs.h header
configure: Checking existence of ZFS Native encryption support  in libzfs.h header
configure: SUPPORTED
configure: Checking existence of vs_*_ashift in fs/zfs.h header
configure: OK
configure: Checking function signature of zpool_get_status
configure: 3 PARAMS
configure: Checking function signature of zpool_scan
configure: 3 params
configure: Checking function signature of zfs_share
configure: 2 params
configure: Checking function signature of zfs_iter_filesystems
configure: 3 params
configure: Checking function signature of zfs_iter_snapspec
configure: 4 params
configure: Checking function signature of zfs_iter_dependents
configure: 4 params
configure: Checking function signature of zfs_iter_bookmarks
configure: 3 params
configure: Checking function signature of zfs_iter_snapshots_sorted
configure: 5 params
configure: Checking function signature of zfs_iter_children
configure: 3 params
configure: Checking function signature of zfs_send_one
configure: 3 params
configure: Checking EZFS_SCRUB_PAUSED presence
configure: OK
configure: Checking ZPOOL_STATUS_ERRATA presence
configure: OK
configure: Checking ZPOOL_STATUS_REBUILDING presence
configure: OK
configure: Checking ZPOOL_STATUS_REBUILD_SCRUB presence
configure: OK
configure: Checking ZPOOL_STATUS_COMPATIBILITY_ERR presence
configure: OK
configure: Checking ZPOOL_STATUS_INCOMPATIBLE_FEAT presence
configure: OK
configure: Checking LZC_SEND_FLAG_EMBED_DATA presence
configure: OK
configure: Checking params for zfs_receive
configure: 6 params
configure: Checking existence of zfs_send_resume and zfs_send_resume_token_to_nvlist
configure: OK
checking for ZFS_MAXNAMELEN defined in libzfs.h... no
configure: Checking existence of renameflags_t in libzfs.h
configure: OK
configure: Checking renameflags_t member names in libzfs.h
configure: RECURSIVE member found
configure: Checking function signature of zfs_rename in libzfs.h
configure: 3 PARAMS
checking for ZPOOL_MAXNAMELEN defined in libzfs.h... no
configure: Checking for resumable member in recvflags_t struct
configure: OK
configure: Checking typedef sendflags_t in libzfs header
configure: OK
configure: Checking attribute name for verbose in sendflags_t struct
configure: Attribute named as verbosity in sendflags_t struct
configure: Checking for dedup member in sendflags_t struct
configure: NOT FOUND
configure: Checking for compress member in sendflags_t struct
configure: OK
configure: Checking for raw member in sendflags_t struct
configure: OK
configure: Checking for backup member in sendflags_t struct
configure: OK
configure: Checking for holds member in sendflags_t struct
configure: OK
configure: Checking for saved member in sendflags_t struct
configure: OK
configure: Checking for progressastitle member in sendflags_t struct
configure: OK

-------------------------------------------
   RUNNING TESTS ON libzfs_core.h HEADER
-------------------------------------------
checking for libzfs_core.h... yes
configure: Verifying lzc_bookmark existence
configure: OK
configure: Verifying existence and params of lzc_send_space
configure: 4 params
configure: Verifying lzc_sync existence
configure: OK
configure: Verifying lzc_wait existence
configure: OK

-----------------------------------------------
   RUNNING TESTS ON zfeature_common.h HEADER
-----------------------------------------------
configure: Verifying existence of zfeature_common.h
checking for zfeature_common.h... yes
configure: OK
configure: Checking supported SPA features

-----------------------------------------
   RUNNING TESTS ON zfs_ioctl.h HEADER
-----------------------------------------
configure: Verifying existence of zfs_ioctl.h
checking for sys/zfs_ioctl.h... no
configure: NOT FOUND

--------------------------------------
   RUNNING TESTS ON nvpair.h HEADER
--------------------------------------
checking for sys/nvpair.h... yes
configure: Nvpair.h header under sys

--------------------------------------------------------
   RUNNING TESTS ON sys/zfs_context_userland.h HEADER
--------------------------------------------------------
checking for sys/zfs_context_userland.h... no

----------------------
   GENERATING FILES
----------------------
configure: creating ./config.status
config.status: creating pxd/config.pxi
config.status: creating pxd/sendflags.pxi
config.status: creating pxd/spa_features.pxi
config.status: creating pxd/userquota_props.pxi
config.status: creating pxd/zpool_status.pxi
config.status: creating config.py
config.status: creating Makefile
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/zbw6w9qazd2gb06sv01q13gwm8jdlz9s-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py:92: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated.
!!

        ********************************************************************************
        Requirements should be satisfied by a PEP 517 installer.
        If you are using pip, you can try `pip install --use-pep517`.

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.
        ********************************************************************************

!!
  dist.fetch_build_eggs(dist.setup_requires)
running bdist_wheel
running build
running build_ext
cythoning libzfs.pyx to libzfs.c
warning: ./pxd/libzfs.pxd:156:8: 'EZFS_SCRUB_PAUSED' redeclared 
building 'libzfs' extension
creating build/temp.linux-x86_64-cpython-312
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/bjzcn2mi0vi0wpn5hpn213vfqhyd3yng-libxcrypt-4.5.2/include -fPIC -I/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/include/python3.12 -c libzfs.c -o build/temp.linux-x86_64-cpython-312/libzfs.o -DCYTHON_FALLTHROUGH -I/nix/store/6mjxv42nqs274agf3k8gja7vvs5zf61l-zfs-user-2.4.0-dev/include/libzfs -I/nix/store/6mjxv42nqs274agf3k8gja7vvs5zf61l-zfs-user-2.4.0-dev/include/libspl -I/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/include/libzfs -I/nix/store/yvgvplvk0yrdxnwa7i343jyazlmvznqw-python3.12-py-libzfs-25.10.1/include/libspl -D_MACHINE_ENDIAN_H_ -DHAVE_ISSETUGID -D_GNU_SOURCE -Werror=implicit-function-declaration
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_6NVList_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:6032:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 6032 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:6034:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 6034 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:6045:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 6045 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:6058:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 6058 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:6060:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 6060 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_6NVList_12get[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8149:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8149 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8151:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8151 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8160:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8160 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8173:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8173 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_6NVList_16set[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8376:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8376 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8378:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8378 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8380:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8380 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8389:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8389 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:8395:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
 8395 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_6NVList_28items[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12218:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12218 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12236:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12236 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_12ZfsConverter_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12584:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12584 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12586:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12586 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12595:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12595 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_12ZfsConverter_3to_native[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12774:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12774 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12776:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12776 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:12785:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
12785 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_12ZfsConverter_5to_property[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13292:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13292 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13294:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13294 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13303:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13303 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_1parse_zfs_prop[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13683:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13683 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13685:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13685 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13694:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13694 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3serialize_zfs_prop[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13915:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13915 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13917:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13917 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:13926:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
13926 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_5parse_zpool_prop[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14147:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14147 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14149:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14149 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14158:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14158 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7serialize_zpool_prop[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14379:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14379 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14381:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14381 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14390:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14390 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_15validate_draid_configuration[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14917:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14917 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14919:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14919 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14921:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14921 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14923:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14923 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14932:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14932 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14938:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14938 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:14944:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
14944 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_17update_draid_config[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16057:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16057 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16059:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16059 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16061:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16061 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16063:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16063 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16065:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16065 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16074:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16074 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16080:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16080 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16086:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16086 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16092:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16092 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16105:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16105 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16107:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16107 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16109:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16109 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10DiffRecord_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16367:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16367 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16369:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16369 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:16378:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
16378 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_12ZFSException_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17044:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17044 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17046:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17046 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17048:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17048 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17057:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17057 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17063:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17063 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_21ZFSVdevStatsException_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17309:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17309 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17311:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17311 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17313:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17313 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17322:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17322 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17328:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17328 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17341:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17341 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_32ZFSPoolRaidzExpandStatsException_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17504:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17504 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17506:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17506 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17508:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17508 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17517:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17517 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17523:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17523 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17536:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17536 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_25ZFSPoolScanStatsException_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17699:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17699 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17701:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17701 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17703:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17703 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17712:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17712 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17718:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17718 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17731:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17731 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_1__cinit__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17895:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17895 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17897:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17897 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17899:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17899 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17910:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17910 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17916:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17916 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17929:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17929 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17931:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17931 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:17933:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
17933 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_5__exit__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:18629:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
18629 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:18631:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
18631 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:18633:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
18633 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:18642:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
18642 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:18648:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
18648 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_13zpool_events[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19170:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19170 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19172:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19172 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19183:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19183 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19196:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19196 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19198:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19198 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_16zpool_events_single[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19773:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19773 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19775:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19775 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19784:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19784 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:19797:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
19797 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_18datasets_serialized[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24060:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24060 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24062:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24062 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24064:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24064 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24066:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24066 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24068:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24068 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24070:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24070 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24072:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24072 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24083:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24083 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24089:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24089 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24095:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24095 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24101:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24101 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24107:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24107 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24113:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24113 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24126:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24126 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24128:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24128 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24130:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24130 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24132:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24132 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24134:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24134 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24136:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24136 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:24138:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
24138 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_23snapshots_serialized[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28803:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28803 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28805:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28805 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28807:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28807 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28809:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28809 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28811:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28811 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28813:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28813 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28815:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28815 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28826:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28826 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28832:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28832 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28838:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28838 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28844:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28844 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28850:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28850 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28856:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28856 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28869:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28869 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28871:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28871 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28873:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28873 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28875:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28875 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28877:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28877 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28879:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28879 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:28881:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
28881 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_27find_import[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31061:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31061 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31063:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31063 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31065:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31065 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31067:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31067 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31078:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31078 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31084:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31084 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31090:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31090 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31103:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31103 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31105:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31105 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31107:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31107 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:31109:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
31109 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_30import_pool[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32160:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32160 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32162:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32162 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32164:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32164 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32166:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32166 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32168:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32168 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32170:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32170 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32172:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32172 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32181:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32181 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32187:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32187 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32193:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32193 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32199:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32199 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32205:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32205 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32211:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32211 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32224:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32224 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32226:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32226 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32228:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32228 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32230:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32230 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_32__import_pool[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32419:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32419 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32421:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32421 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32423:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32423 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32425:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32425 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32427:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32427 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32429:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32429 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32431:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32431 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32440:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32440 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32446:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32446 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32452:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32452 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32458:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32458 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32464:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32464 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32470:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32470 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32483:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32483 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32485:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32485 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32487:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32487 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:32489:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
32489 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_44create[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34884:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34884 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34886:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34886 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34888:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34888 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34890:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34890 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34892:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34892 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34901:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34901 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34907:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34907 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34913:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34913 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34919:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34919 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:34932:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
34932 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_46destroy[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:35972:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
35972 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:35974:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
35974 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:35983:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
35983 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:35996:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
35996 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_48receive[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36477:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36477 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36479:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36479 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36481:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36481 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36483:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36483 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36485:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36485 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36487:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36487 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36489:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36489 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36498:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36498 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36504:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36504 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36510:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36510 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36516:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36516 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36522:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36522 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36528:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36528 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36541:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36541 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36543:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36543 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36545:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36545 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36547:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36547 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:36549:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
36549 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_52generate_history_opts[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:38305:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
38305 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:38307:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
38307 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:38316:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
38316 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_3ZFS_56send_resume[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:39134:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
39134 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:39136:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
39136 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:39138:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
39138 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:39147:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
39147 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:39153:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
39153 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:39166:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
39166 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSProperty_11inherit[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:43969:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
43969 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:43971:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
43971 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:43982:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
43982 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:43995:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
43995 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:43997:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
43997 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_15ZFSUserProperty_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:44930:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
44930 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSVdev_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:47775:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
47775 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:47777:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
47777 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:47779:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
47779 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:47788:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
47788 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:47794:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
47794 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:47807:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
47807 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSVdev_7asdict[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:48190:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
48190 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:48208:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
48208 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSVdev_23offline[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:50712:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
50712 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:50730:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
50730 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSVdev_25online[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:51139:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
51139 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:51157:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
51157 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_16ZPoolRaidzExpand_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:54353:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
54353 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:54355:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
54355 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:54364:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
54364 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZPoolScrub_1__init__[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:56112:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
56112 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:56114:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
56114 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:56123:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
56123 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_11asdict[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:58766:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
58766 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:58784:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
58784 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_24sync[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:65780:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
65780 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:65798:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
65798 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_26_encryption_common[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66100:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66100 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_28create[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66523:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66523 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66525:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66525 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66527:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66527 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66529:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66529 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66531:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66531 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66540:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66540 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66546:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66546 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66552:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66552 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66558:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66558 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66571:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66571 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66573:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66573 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:66575:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
66575 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_30attach_vdevs[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:67667:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
67667 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:67669:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
67669 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:67678:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
67678 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:67691:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
67691 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_12vdev_by_guid_1search_vdev[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:68023:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
68023 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:68025:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
68025 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:68034:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
68034 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_7ZFSPool_46ddt_prune[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:69817:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
69817 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:69819:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
69819 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:69830:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
69830 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:69843:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
69843 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:69845:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
69845 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_15ZFSPropertyDict_14get[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72785:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72785 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72787:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72787 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72796:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72796 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72809:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72809 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_15ZFSPropertyDict_16setdefault[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72955:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72955 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72957:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72957 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72966:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72966 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:72979:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
72979 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_15ZFSPropertyDict_30update[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:73520:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
73520 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:73538:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
73538 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_9ZFSObject_11rename[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74877:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74877 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74879:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74879 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74881:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74881 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74883:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74883 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74892:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74892 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74898:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74898 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74904:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74904 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74917:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74917 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74919:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74919 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:74921:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
74921 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_9ZFSObject_13delete[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:75192:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
75192 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:75210:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
75210 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_9ZFSObject_15get_send_space[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:75440:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
75440 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:75458:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
75458 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSResource_1get_dependents[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:76118:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
76118 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:76136:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
76136 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pf_6libzfs_11ZFSResource_5userspace[m[K’:
[01m[Klibzfs.c:77693:86:[m[K [01;31m[Kerror: [m[Kpassing argument 3 of ‘[01m[Kzfs_userspace[m[K’ from incompatible pointer type [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types]8;;[m[K]
77693 |           __pyx_v_ret = zfs_userspace(__pyx_v_self->__pyx_base.handle, __pyx_v_prop, [01;34m[K_[m[K[01;34m[K_[m[K[01;34m[Kp[m[K[01;34m[Ky[m[K[01;34m[Kx[m[K[01;34m[K_[m[K[01;34m[Kf[m[K[01;34m[K_[m[K[01;34m[K6[m[K[01;34m[Kl[m[K[01;34m[Ki[m[K[01;34m[Kb[m[K[01;34m[Kz[m[K[01;34m[Kf[m[K[01;34m[Ks[m[K[01;34m[K_[m[K[01;34m[K1[m[K[01;34m[K1[m[K[01;34m[KZ[m[K[01;34m[KF[m[K[01;34m[KS[m[K[01;34m[KR[m[K[01;34m[Ke[m[K[01;34m[Ks[m[K[01;34m[Ko[m[K[01;34m[Ku[m[K[01;34m[Kr[m[K[01;34m[Kc[m[K[01;34m[Ke[m[K[01;34m[K_[m[K[01;34m[K_[m[K[01;34m[Ku[m[K[01;34m[Ks[m[K[01;34m[Ke[m[K[01;34m[Kr[m[K[01;34m[Ks[m[K[01;34m[Kp[m[K[01;34m[Ka[m[K[01;34m[Kc[m[K[01;34m[Ke[m[K[01;34m[K_[m[K[01;34m[Kc[m[K[01;34m[Kb[m[K, ((void *)__pyx_v_result));
      |                                                                                      [01;34m[K^[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
      |                                                                                      [01;34m[K|[m[K
      |                                                                                      [01;34m[Kint (*)(void *, const char *, uint32_t,  uint64_t) {aka int (*)(void *, const char *, unsigned int,  long unsigned int)}[m[K
In file included from [01m[Klibzfs.c:750[m[K:
[01m[K/nix/store/6mjxv42nqs274agf3k8gja7vvs5zf61l-zfs-user-2.4.0-dev/include/libzfs/libzfs.h:877:5:[m[K [01;36m[Knote: [m[Kexpected ‘[01m[K[01;32m[Kzfs_userspace_cb_t[m[K’ {aka [m[K‘[01m[K[01;32m[Kint (*)(void *, const char *, unsigned int,  long unsigned int,  long unsigned int)[m[K’}[m[K but argument is of type ‘[01m[K[01;34m[Kint (*)(void *, const char *, uint32_t,  uint64_t)[m[K’ {aka [m[K‘[01m[K[01;34m[Kint (*)(void *, const char *, unsigned int,  long unsigned int)[m[K’}[m[K
  877 |     [01;32m[Kz[m[K[01;32m[Kf[m[K[01;32m[Ks[m[K[01;32m[K_[m[K[01;32m[Ku[m[K[01;32m[Ks[m[K[01;32m[Ke[m[K[01;32m[Kr[m[K[01;32m[Ks[m[K[01;32m[Kp[m[K[01;32m[Ka[m[K[01;32m[Kc[m[K[01;32m[Ke[m[K[01;32m[K_[m[K[01;32m[Kc[m[K[01;32m[Kb[m[K[01;32m[K_[m[K[01;32m[Kt[m[K, void *);
      |     [01;32m[K^[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K
[01m[Klibzfs.c:77411:12:[m[K [01;36m[Knote: [m[K‘[01m[K[01;34m[K__pyx_f_6libzfs_11ZFSResource__userspace_cb[m[K[m[K’ declared here
77411 | static int [01;34m[K_[m[K[01;34m[K_[m[K[01;34m[Kp[m[K[01;34m[Ky[m[K[01;34m[Kx[m[K[01;34m[K_[m[K[01;34m[Kf[m[K[01;34m[K_[m[K[01;34m[K6[m[K[01;34m[Kl[m[K[01;34m[Ki[m[K[01;34m[Kb[m[K[01;34m[Kz[m[K[01;34m[Kf[m[K[01;34m[Ks[m[K[01;34m[K_[m[K[01;34m[K1[m[K[01;34m[K1[m[K[01;34m[KZ[m[K[01;34m[KF[m[K[01;34m[KS[m[K[01;34m[KR[m[K[01;34m[Ke[m[K[01;34m[Ks[m[K[01;34m[Ko[m[K[01;34m[Ku[m[K[01;34m[Kr[m[K[01;34m[Kc[m[K[01;34m[Ke[m[K[01;34m[K_[m[K[01;34m[K_[m[K[01;34m[Ku[m[K[01;34m[Ks[m[K[01;34m[Ke[m[K[01;34m[Kr[m[K[01;34m[Ks[m[K[01;34m[Kp[m[K[01;34m[Ka[m[K[01;34m[Kc[m[K[01;34m[Ke[m[K[01;34m[K_[m[K[01;34m[Kc[m[K[01;34m[Kb[m[K(void *__pyx_v_data, char const *__pyx_v_domain, uint32_t __pyx_v_rid, uint64_t __pyx_v_space) {
      |            [01;34m[K^[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
[01m[K/nix/store/6mjxv42nqs274agf3k8gja7vvs5zf61l-zfs-user-2.4.0-dev/include/libzfs/libzfs.h:873:15:[m[K [01;36m[Knote: [m[K‘[01m[K[01;32m[Kzfs_userspace_cb_t[m[K[m[K’ declared here
  873 | typedef int (*[01;32m[Kz[m[K[01;32m[Kf[m[K[01;32m[Ks[m[K[01;32m[K_[m[K[01;32m[Ku[m[K[01;32m[Ks[m[K[01;32m[Ke[m[K[01;32m[Kr[m[K[01;32m[Ks[m[K[01;32m[Kp[m[K[01;32m[Ka[m[K[01;32m[Kc[m[K[01;32m[Ke[m[K[01;32m[K_[m[K[01;32m[Kc[m[K[01;32m[Kb[m[K[01;32m[K_[m[K[01;32m[Kt[m[K)(void *arg, const char *domain,
      |               [01;32m[K^[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_1asdict[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77945:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77945 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77947:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77947 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77949:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77949 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77960:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77960 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77966:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77966 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77979:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77979 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77981:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77981 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:77983:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
77983 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_5load_key[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85277:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85277 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85279:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85279 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85281:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85281 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85292:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85292 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85298:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85298 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85311:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85311 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85313:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85313 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85315:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85315 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_7check_key[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85415:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85415 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85417:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85417 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85428:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85428 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85441:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85441 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85443:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85443 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_9unload_key[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85648:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85648 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:85666:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
85666 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_11change_key[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86507:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86507 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86509:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86509 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86511:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86511 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86513:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86513 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86524:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86524 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86530:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86530 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86536:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86536 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86549:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86549 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86551:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86551 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86553:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86553 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:86555:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
86555 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_13destroy_snapshot[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:88404:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
88404 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:88406:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
88406 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:88415:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
88415 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:88428:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
88428 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pf_6libzfs_10ZFSDataset_12destroy_snapshot[m[K’:
[01m[Klibzfs.c:88512:85:[m[K [01;35m[Kwarning: [m[Kpassing argument 2 of ‘[01m[Kzfs_destroy_snaps[m[K’ discards ‘[01m[Kconst[m[K’ qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
88512 |         __pyx_v_ret = zfs_destroy_snaps(__pyx_v_self->__pyx_base.__pyx_base.handle, [01;35m[K__pyx_v_c_name[m[K, __pyx_v_defer_deletion);
      |                                                                                     [01;35m[K^~~~~~~~~~~~~~[m[K
[01m[K/nix/store/6mjxv42nqs274agf3k8gja7vvs5zf61l-zfs-user-2.4.0-dev/include/libzfs/libzfs.h:771:49:[m[K [01;36m[Knote: [m[Kexpected ‘[01m[K[01;32m[Kchar *[m[K[m[K’ but argument is of type ‘[01m[K[01;34m[Kconst char *[m[K[m[K’
  771 | _LIBZFS_H int zfs_destroy_snaps(zfs_handle_t *, [01;32m[Kc[m[K[01;32m[Kh[m[K[01;32m[Ka[m[K[01;32m[Kr[m[K[01;32m[K [m[K[01;32m[K*[m[K, boolean_t);
      |                                                 [01;32m[K^[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_17mount_recursive[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89004:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89004 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89006:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89006 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89008:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89008 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89019:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89019 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89025:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89025 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89038:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89038 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89040:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89040 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89042:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89042 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_19_mount_recursive[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89191:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89191 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89193:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89193 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89195:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89195 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89204:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89204 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89210:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89210 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_21umount[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89704:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89704 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:89722:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
89722 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_23umount_recursive[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90001:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90001 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90019:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90019 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_25send[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90269:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90269 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90271:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90271 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90273:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90273 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90275:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90275 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90284:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90284 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90290:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90290 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90296:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90296 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90309:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90309 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90311:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90311 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90313:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90313 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_29snapshot[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90846:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90846 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90848:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90848 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90850:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90850 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90859:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90859 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90865:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90865 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90878:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90878 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:90880:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
90880 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_31receive[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91263:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91263 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91265:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91265 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91267:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91267 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91269:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91269 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91271:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91271 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91273:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91273 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91282:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91282 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91288:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91288 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91294:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91294 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91300:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91300 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91306:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91306 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91319:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91319 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91321:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91321 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91323:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91323 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91325:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91325 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91327:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91327 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_10ZFSDataset_33diff[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91516:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91516 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91518:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91518 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:91527:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
91527 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSSnapshot_3rollback[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:92765:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
92765 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:92783:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
92783 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSSnapshot_7clone[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93320:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93320 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93322:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93322 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93331:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93331 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93344:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93344 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSSnapshot_9hold[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93734:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93734 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93736:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93736 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93745:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93745 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:93758:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
93758 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSSnapshot_11release[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94071:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94071 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94073:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94073 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94082:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94082 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94095:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94095 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSSnapshot_13delete[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94411:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94411 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94413:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94413 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94415:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94415 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94426:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94426 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94432:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94432 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94445:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94445 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94447:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94447 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:94449:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
94449 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_11ZFSSnapshot_15send[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95123:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95123 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95125:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95125 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95127:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95127 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95136:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95136 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95142:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95142 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95155:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95155 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:95157:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
95157 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_19nicestrtonum[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:97171:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
97171 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:97173:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
97173 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:97182:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
97182 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_25__pyx_unpickle_ZPoolProperty[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98304:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98304 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98306:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98306 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98308:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98308 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98317:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98317 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98323:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98323 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_27__pyx_unpickle_ZFSProperty[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98716:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98716 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98718:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98718 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98720:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98720 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98729:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98729 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:98735:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
98735 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_29__pyx_unpickle_ZFSUserProperty[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99189:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99189 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99191:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99191 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99193:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99193 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99202:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99202 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99208:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99208 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_31__pyx_unpickle_ZFSVdev[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99685:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99685 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99687:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99687 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99689:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99689 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99698:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99698 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:99704:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
99704 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibzfs.c:[m[K In function ‘[01m[K__pyx_pw_6libzfs_33__pyx_unpickle_ZFSPropertyDict[m[K’:
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:100134:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
100134 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
       |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:100136:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
100136 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
       |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:100138:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
100138 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
       |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:100147:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
100147 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
       |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kstatement with no effect [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-value-Wunused-value]8;;[m[K]
[01m[Klibzfs.c:100153:9:[m[K [01;36m[Knote: [m[Kin expansion of macro ‘[01m[KCYTHON_FALLTHROUGH[m[K’
100153 |         [01;36m[KCYTHON_FALLTHROUGH[m[K;
       |         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
error: command '/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/gcc' failed with exit code 1
```
