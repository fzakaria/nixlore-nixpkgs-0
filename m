From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] it87: unstable-2025-12-26 -> unstable-2026-08-25
Date: Mon, 07 Sep 2026 22:57:09 +0000
Message-ID: <557115.c5576425356@nixpkgs.nixlore.dev>
In-Reply-To: <557115@nixpkgs.nixlore.dev>
References: <557115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557115#issuecomment-5576425356
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557115`
Commit: `f681b2d6c8646adf602c7d6fe21f3ae4a26c458c`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.it87
- linuxKernel.packages.linux_5_15.it87
- linuxKernel.packages.linux_6_1.it87

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_12.it87
- linuxPackages.it87 (linuxKernel.packages.linux_6_18.it87)
- linuxKernel.packages.linux_6_6.it87
- linuxKernel.packages.linux_7_1.it87
- linuxPackages_latest.it87 (linuxKernel.packages.linux_7_2.it87)
- linuxPackages_xanmod.it87 (linuxKernel.packages.linux_xanmod.it87)
- linuxPackages_xanmod_latest.it87 (linuxKernel.packages.linux_xanmod_latest.it87, linuxPackages_xanmod_stable.it87)
- linuxPackages_zen.it87 (linuxKernel.packages.linux_zen.it87)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.it87
<pre>/nix/store/mz44z7lgkdq42pfz5r39lc3f8jlfn4b4-linux-5.10.269-dev/lib/modules/5.10.269/source/include/linux/device/class.h:259:9: note: macro &#x27;class_create&#x27; defined here
  259 | #define class_create(owner, name)               \
      |         ^~~~~~~~~~~~
/build/source/it87.c:4732:26: error: &#x27;class_create&#x27; undeclared (first use in this function); did you mean &#x27;vfs_create&#x27;?
 4732 |         gigabyte_class = class_create(&quot;gigabyte&quot;);
      |                          ^~~~~~~~~~~~
      |                          vfs_create
/build/source/it87.c:4732:26: note: each undeclared identifier is reported only once for each function it appears in
/build/source/it87.c: In function &#x27;it87_check_pwm&#x27;:
/build/source/it87.c:6433:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
 6433 |         int tmp = data-&gt;read(data, IT87_REG_FAN_CTL);
      |         ^~~
/build/source/it87.c: At top level:
/build/source/it87.c:6812:1: error: duplicate &#x27;static&#x27;
 6812 | static DEFINE_SIMPLE_DEV_PM_OPS(it87_dev_pm_ops, it87_suspend, it87_resume);
      | ^~~~~~
make[3]: *** [/nix/store/mz44z7lgkdq42pfz5r39lc3f8jlfn4b4-linux-5.10.269-dev/lib/modules/5.10.269/source/scripts/Makefile.build:286: /build/source/it87.o] Error 1
make[2]: *** [/nix/store/mz44z7lgkdq42pfz5r39lc3f8jlfn4b4-linux-5.10.269-dev/lib/modules/5.10.269/source/Makefile:1853: /build/source] Error 2
make[1]: *** [/nix/store/mz44z7lgkdq42pfz5r39lc3f8jlfn4b4-linux-5.10.269-dev/lib/modules/5.10.269/source/Makefile:192: __sub-make] Error 2
make: *** [Makefile:81: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.it87
<pre> 4732 |         gigabyte_class = class_create(&quot;gigabyte&quot;);
      |                                                 ^
In file included from /nix/store/ydif3c7x0nva9cf2imqvidlm62rhjrig-linux-5.15.220-dev/lib/modules/5.15.220/source/include/linux/device.h:31,
                 from /nix/store/ydif3c7x0nva9cf2imqvidlm62rhjrig-linux-5.15.220-dev/lib/modules/5.15.220/source/include/linux/platform_device.h:13,
                 from /build/source/it87.c:67:
/nix/store/ydif3c7x0nva9cf2imqvidlm62rhjrig-linux-5.15.220-dev/lib/modules/5.15.220/source/include/linux/device/class.h:273:9: note: macro &#x27;class_create&#x27; defined here
  273 | #define class_create(owner, name)               \
      |         ^~~~~~~~~~~~
/build/source/it87.c:4732:26: error: &#x27;class_create&#x27; undeclared (first use in this function); did you mean &#x27;vfs_create&#x27;?
 4732 |         gigabyte_class = class_create(&quot;gigabyte&quot;);
      |                          ^~~~~~~~~~~~
      |                          vfs_create
/build/source/it87.c:4732:26: note: each undeclared identifier is reported only once for each function it appears in
/build/source/it87.c: In function &#x27;it87_check_pwm&#x27;:
/build/source/it87.c:6433:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
 6433 |         int tmp = data-&gt;read(data, IT87_REG_FAN_CTL);
      |         ^~~
make[2]: *** [/nix/store/ydif3c7x0nva9cf2imqvidlm62rhjrig-linux-5.15.220-dev/lib/modules/5.15.220/source/scripts/Makefile.build:289: /build/source/it87.o] Error 1
make[1]: *** [/nix/store/ydif3c7x0nva9cf2imqvidlm62rhjrig-linux-5.15.220-dev/lib/modules/5.15.220/source/Makefile:1924: /build/source] Error 2
make: *** [Makefile:81: modules] Error 2</pre>

linuxKernel.packages.linux_6_1.it87
<pre>build flags: SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash CC=/nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/bin/gcc LD=/nix/store/5pa1282x1sasbwhmnah6bny1g9pc2lj1-binutils-2.46/bin/ld AR=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/ar NM=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/nm STRIP=/nix/store/5pa1282x1sasbwhmnah6bny1g9pc2lj1-binutils-2.46/bin/strip OBJCOPY=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/objcopy OBJDUMP=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/objdump READELF=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/readelf HOSTCC=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/cc HOSTCXX=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/c++ HOSTAR=/nix/store/rm982p6i9ry7rwq5jn638kdpv0a2331f-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/rm982p6i9ry7rwq5jn638kdpv0a2331f-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187/build TARGET=6.1.187 KERNEL_MODULES=/nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187 MODDESTDIR=\$\(out\)/lib/modules/6.1.187/kernel/drivers/hwmon
  CC [M]  /build/source/it87.o
/build/source/it87.c: In function &#x27;gigabyte_ids_init&#x27;:
/build/source/it87.c:4732:49: error: macro &#x27;class_create&#x27; requires 2 arguments, but only 1 given
 4732 |         gigabyte_class = class_create(&quot;gigabyte&quot;);
      |                                                 ^
In file included from /nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187/source/include/linux/device.h:31,
                 from /nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187/source/include/linux/platform_device.h:13,
                 from /build/source/it87.c:67:
/nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187/source/include/linux/device/class.h:273:9: note: macro &#x27;class_create&#x27; defined here
  273 | #define class_create(owner, name)               \
      |         ^~~~~~~~~~~~
/build/source/it87.c:4732:26: error: &#x27;class_create&#x27; undeclared (first use in this function); did you mean &#x27;vfs_create&#x27;?
 4732 |         gigabyte_class = class_create(&quot;gigabyte&quot;);
      |                          ^~~~~~~~~~~~
      |                          vfs_create
/build/source/it87.c:4732:26: note: each undeclared identifier is reported only once for each function it appears in
make[2]: *** [/nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187/source/scripts/Makefile.build:250: /build/source/it87.o] Error 1
make[1]: *** [/nix/store/7fiy8z0ja11i0yjzwh1dxk5g9jsf8rym-linux-6.1.187-dev/lib/modules/6.1.187/source/Makefile:2025: /build/source] Error 2
make: *** [Makefile:81: modules] Error 2</pre>
