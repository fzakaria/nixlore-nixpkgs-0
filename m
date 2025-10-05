From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] Enable Virtualbox guest additions for AARCH64
Date: Sun, 05 Oct 2025 03:39:57 +0000
Message-ID: <434952.c3368719450@nixpkgs.nixlore.dev>
In-Reply-To: <434952@nixpkgs.nixlore.dev>
References: <434952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434952#issuecomment-3368719450
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434952`
Commit: [`fc85a7ff422ffa4c7709b9fff5a361dada4f9193`](https://github.com/NixOS/nixpkgs/commit/fc85a7ff422ffa4c7709b9fff5a361dada4f9193) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc85a7ff422ffa4c7709b9fff5a361dada4f9193..pull/434952/head))
Merge: [`148fef746cc856bd5136e1b08ec4764a92601849`](https://github.com/NixOS/nixpkgs/commit/148fef746cc856bd5136e1b08ec4764a92601849)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18250519301

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_6_15.virtualboxGuestAdditions

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_latest.virtualboxGuestAdditions

  :white_check_mark: 15 packages built:

- linuxPackages_5_10_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxPackages_5_15_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_16.virtualboxGuestAdditions
- linuxPackages_6_1_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_6_6_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_6_hardened.virtualboxGuestAdditions)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)

---

Error logs: `x86_64-linux`

linuxPackages_latest.virtualboxGuestAdditions
<pre>regops.c:3926:23: note: (near initialization for &#x27;vbsf_reg_aops.write_begin&#x27;)
regops.c:3927:23: warning: initialization of &#x27;int (*)(const struct kiocb *, struct address_space *, loff_t,  unsigned int,  unsigned int,  struct folio *, void *)&#x27; {aka &#x27;int (*)(const struct kiocb *, struct address_space *, long long int,  unsigned int,  unsigned int,  struct folio *, void *)&#x27;} from incompatible pointer type &#x27;int (*)(struct file *, struct address_space *, loff_t,  unsigned int,  unsigned int,  struct folio *, void *)&#x27; {aka &#x27;int (*)(struct file *, struct address_space *, long long int,  unsigned int,  unsigned int,  struct folio *, void *)&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 3927 |     .write_end      = vbsf_write_end,
      |                       ^~~~~~~~~~~~~~
regops.c:3927:23: note: (near initialization for &#x27;vbsf_reg_aops.write_end&#x27;)
vfsmod.c: In function &#x27;vbsf_read_super_aux&#x27;:
vfsmod.c:917:13: error: &#x27;struct super_block&#x27; has no member named &#x27;s_d_op&#x27;; did you mean &#x27;s_op&#x27;?
  917 |         sb-&gt;s_d_op      = &amp;vbsf_dentry_ops;
      |             ^~~~~~
      |             s_op
make[5]: *** [/nix/store/zk1zwqbn97zn0mshy5v05q99h8b0pizk-linux-6.17-dev/lib/modules/6.17.0/source/scripts/Makefile.build:287: vfsmod.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/zk1zwqbn97zn0mshy5v05q99h8b0pizk-linux-6.17-dev/lib/modules/6.17.0/source/Makefile:2011: .] Error 2
make[3]: *** [/nix/store/zk1zwqbn97zn0mshy5v05q99h8b0pizk-linux-6.17-dev/lib/modules/6.17.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make[2]: *** [/nix/store/zk1zwqbn97zn0mshy5v05q99h8b0pizk-linux-6.17-dev/lib/modules/6.17.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/zk1zwqbn97zn0mshy5v05q99h8b0pizk-linux-6.17-dev/lib/modules/6.17.0/build&#x27;
make[1]: *** [/build/src/vboxguest-7.1.12_NixOS/vboxsf/Makefile-footer.gmk:146: vboxsf] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make: *** [Makefile:58: vboxsf] Error 1</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_6_15.virtualboxGuestAdditions

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_5_10_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_latest.virtualboxGuestAdditions

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxPackages_5_15_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_16.virtualboxGuestAdditions
- linuxPackages_6_1_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_6_6_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_6_hardened.virtualboxGuestAdditions)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
<pre>=== Building &#x27;vboxsf&#x27; module ===
make[1]: Entering directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/xhvpv0spa0d8kgd4w05y53ba3bam4v3l-linux-5.10.245-dev/lib/modules/5.10.245/build M=/build/src/vboxguest-7.1.12_NixOS/vboxsf SRCROOT=/build/src/vboxguest-7.1.12_NixOS/vboxsf -j4 modules
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/vfsmod.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/dirops.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/lnkops.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.o
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c: In function &#x27;vbsf_lock_user_pages_failed_check_kernel&#x27;:
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c:1452:24: error: &#x27;TASK_SIZE_MAX&#x27; undeclared (first use in this function); did you mean &#x27;TASK_SIZE_32&#x27;?
 1452 |         &amp;&amp; uPtrFrom &gt;= TASK_SIZE_MAX)
      |                        ^~~~~~~~~~~~~
      |                        TASK_SIZE_32
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c:1452:24: note: each undeclared identifier is reported only once for each function it appears in
make[4]: *** [/nix/store/xhvpv0spa0d8kgd4w05y53ba3bam4v3l-linux-5.10.245-dev/lib/modules/5.10.245/source/scripts/Makefile.build:286: /build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/xhvpv0spa0d8kgd4w05y53ba3bam4v3l-linux-5.10.245-dev/lib/modules/5.10.245/source/Makefile:1851: /build/src/vboxguest-7.1.12_NixOS/vboxsf] Error 2
make[2]: *** [/nix/store/xhvpv0spa0d8kgd4w05y53ba3bam4v3l-linux-5.10.245-dev/lib/modules/5.10.245/source/Makefile:192: __sub-make] Error 2
make[1]: *** [/build/src/vboxguest-7.1.12_NixOS/vboxsf/Makefile-footer.gmk:146: vboxsf] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make: *** [Makefile:58: vboxsf] Error 1</pre>

linuxPackages_5_10_hardened.virtualboxGuestAdditions
<pre>=== Building &#x27;vboxsf&#x27; module ===
make[1]: Entering directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/x8lnkg111vpmcj2s3kijq8wrvp97rjdg-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build M=/build/src/vboxguest-7.1.12_NixOS/vboxsf SRCROOT=/build/src/vboxguest-7.1.12_NixOS/vboxsf -j4 modules
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/vfsmod.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/dirops.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/lnkops.o
  CC [M]  /build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.o
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c: In function &#x27;vbsf_lock_user_pages_failed_check_kernel&#x27;:
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c:1452:24: error: &#x27;TASK_SIZE_MAX&#x27; undeclared (first use in this function); did you mean &#x27;TASK_SIZE_32&#x27;?
 1452 |         &amp;&amp; uPtrFrom &gt;= TASK_SIZE_MAX)
      |                        ^~~~~~~~~~~~~
      |                        TASK_SIZE_32
/build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.c:1452:24: note: each undeclared identifier is reported only once for each function it appears in
make[4]: *** [/nix/store/x8lnkg111vpmcj2s3kijq8wrvp97rjdg-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/scripts/Makefile.build:286: /build/src/vboxguest-7.1.12_NixOS/vboxsf/regops.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/x8lnkg111vpmcj2s3kijq8wrvp97rjdg-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:1852: /build/src/vboxguest-7.1.12_NixOS/vboxsf] Error 2
make[2]: *** [/nix/store/x8lnkg111vpmcj2s3kijq8wrvp97rjdg-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:192: __sub-make] Error 2
make[1]: *** [/build/src/vboxguest-7.1.12_NixOS/vboxsf/Makefile-footer.gmk:146: vboxsf] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make: *** [Makefile:58: vboxsf] Error 1</pre>

linuxPackages_latest.virtualboxGuestAdditions
<pre>regops.c:3926:23: note: (near initialization for &#x27;vbsf_reg_aops.write_begin&#x27;)
regops.c:3927:23: warning: initialization of &#x27;int (*)(const struct kiocb *, struct address_space *, loff_t,  unsigned int,  unsigned int,  struct folio *, void *)&#x27; {aka &#x27;int (*)(const struct kiocb *, struct address_space *, long long int,  unsigned int,  unsigned int,  struct folio *, void *)&#x27;} from incompatible pointer type &#x27;int (*)(struct file *, struct address_space *, loff_t,  unsigned int,  unsigned int,  struct folio *, void *)&#x27; {aka &#x27;int (*)(struct file *, struct address_space *, long long int,  unsigned int,  unsigned int,  struct folio *, void *)&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 3927 |     .write_end      = vbsf_write_end,
      |                       ^~~~~~~~~~~~~~
regops.c:3927:23: note: (near initialization for &#x27;vbsf_reg_aops.write_end&#x27;)
vfsmod.c: In function &#x27;vbsf_read_super_aux&#x27;:
vfsmod.c:917:13: error: &#x27;struct super_block&#x27; has no member named &#x27;s_d_op&#x27;; did you mean &#x27;s_op&#x27;?
  917 |         sb-&gt;s_d_op      = &amp;vbsf_dentry_ops;
      |             ^~~~~~
      |             s_op
make[5]: *** [/nix/store/ix1by92k5p1s4x5h2qdf18izdijbhb8l-linux-6.17-dev/lib/modules/6.17.0/source/scripts/Makefile.build:287: vfsmod.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/ix1by92k5p1s4x5h2qdf18izdijbhb8l-linux-6.17-dev/lib/modules/6.17.0/source/Makefile:2011: .] Error 2
make[3]: *** [/nix/store/ix1by92k5p1s4x5h2qdf18izdijbhb8l-linux-6.17-dev/lib/modules/6.17.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make[2]: *** [/nix/store/ix1by92k5p1s4x5h2qdf18izdijbhb8l-linux-6.17-dev/lib/modules/6.17.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/ix1by92k5p1s4x5h2qdf18izdijbhb8l-linux-6.17-dev/lib/modules/6.17.0/build&#x27;
make[1]: *** [/build/src/vboxguest-7.1.12_NixOS/vboxsf/Makefile-footer.gmk:146: vboxsf] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.1.12_NixOS/vboxsf&#x27;
make: *** [Makefile:58: vboxsf] Error 1</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
