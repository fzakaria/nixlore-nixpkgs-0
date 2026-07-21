From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel: invalid variable name: `KERNEL_KCFLAGS+'
Date: Tue, 21 Jul 2026 17:11:53 +0000
Message-ID: <473637.c5036895060@nixpkgs.nixlore.dev>
In-Reply-To: <473637@nixpkgs.nixlore.dev>
References: <473637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473637#issuecomment-5036895060
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here with
```nix
{
  extraMakeFlags =
    let
      platform = config.nixpkgs.hostPlatform.gcc;
    in
    lib.concatMap # https://github.com/NixOS/nixpkgs/pull/431961#issuecomment-5035234990
      (
        key:
        lib.optional (platform ? arch) "${key}+=-march=${platform.arch}"
        ++ lib.optional (platform ? tune) "${key}+=-mtune=${platform.tune}"
      )
      [
        "KCFLAGS"
        "KCPPFLAGS"
      ];
}
```
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3a86rbglszndkaga4w4ckprgi6jrn7d4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qw934cj3lf7mp81jka8kmkx26zmfmqdd-6fb72fda0f60d9efb591e320f83f78b19ec451cc.patch?full_index=1
patching file module/zfs/zio.c
Hunk #1 succeeded at 3837 (offset 7 lines).
Hunk #2 succeeded at 3867 (offset 7 lines).
Hunk #3 succeeded at 3881 (offset 7 lines).
patching script interpreter paths in scripts
scripts/commitcheck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/zfs-tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/bash"
scripts/zfs-helpers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/spdxcheck.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/l9lwq7by1p4bpayh2q6l69s41m0s1rik-perl-5.42.0/bin/perl"
scripts/paxcheck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/mancheck.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/zloop.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/bash"
scripts/zimport.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/bash"
scripts/zfs_prepare_disk: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/zfs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/zfs-tests-color.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/update_authors.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/l9lwq7by1p4bpayh2q6l69s41m0s1rik-perl-5.42.0/bin/perl"
scripts/man-dates.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/make_gitrev.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/kmodtool: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/bash"
scripts/dkms.postbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/dkms.mkconf: interpreter directive changed from "#!/bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
scripts/cstyle.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/l9lwq7by1p4bpayh2q6l69s41m0s1rik-perl-5.42.0/bin/perl"
scripts/convert_wycheproof.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/l9lwq7by1p4bpayh2q6l69s41m0s1rik-perl-5.42.0/bin/perl"
Supported Kernel versions:
Linux-Maximum: 7.0
Linux-Minimum: 4.18
Checking kernelMinSupportedMajorMinor is correct...
Checking kernelMaxSupportedMajorMinor is correct...
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I config
autoreconf: configure.ac: tracing
autoreconf: configure.ac: AM_GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSION
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'config'.
libtoolize: copying file 'config/libtool.m4'
libtoolize: copying file 'config/ltoptions.m4'
libtoolize: copying file 'config/ltsugar.m4'
libtoolize: copying file 'config/ltversion.m4'
libtoolize: copying file 'config/lt~obsolete.m4'
autoreconf: running: /nix/store/v4d1v3pcxbmbbvvhdb41h3c44wzf27wl-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/v4d1v3pcxbmbbvvhdb41h3c44wzf27wl-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:50: installing 'config/compile'
configure.ac:41: installing 'config/config.guess'
configure.ac:41: installing 'config/config.sub'
configure.ac:44: installing 'config/install-sh'
configure.ac:44: installing 'config/missing'
Makefile.am: installing 'config/depcomp'
autoreconf: Leaving directory `.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./config/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/4qkm0plf1507hcffkbjzywffh42n46hx-bash-5.3p9/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/nh96h60gb28c0vzi4270jjis1njdmwwb-zfs-kernel-2.4.3-6.18.38 --with-config=kernel --with-tirpc=1 --without-python --with-linux=/nix/store/i2qcdh0jrfnm169nb1m8d5kpj1plqbjw-linux-cachyos-lts-lto-6.18.38-dev/lib/modules/6.18.38-cachyos-lto/source --with-linux-obj=/nix/store/i2qcdh0jrfnm169nb1m8d5kpj1plqbjw-linux-cachyos-lts-lto-6.18.38-dev/lib/modules/6.18.38-cachyos-lto/build KERNEL_CC=/nix/store/1iwljc1hzw03n7iqsvwfgkddb7fjidrd-clang-21.1.8/bin/clang KERNEL_LD=/nix/store/9593zkpcj1fm3hvrzadk8qpdzbzh3hg5-binutils-2.46/bin/ld KERNEL_AR=/nix/store/isdfmkzcgi3qbi0c1wd5milyh5jydsk5-clang-wrapper-21.1.8/bin/ar KERNEL_NM=/nix/store/isdfmkzcgi3qbi0c1wd5milyh5jydsk5-clang-wrapper-21.1.8/bin/nm KERNEL_STRIP=/nix/store/9593zkpcj1fm3hvrzadk8qpdzbzh3hg5-binutils-2.46/bin/strip KERNEL_OBJCOPY=/nix/store/isdfmkzcgi3qbi0c1wd5milyh5jydsk5-clang-wrapper-21.1.8/bin/objcopy KERNEL_OBJDUMP=/nix/store/isdfmkzcgi3qbi0c1wd5milyh5jydsk5-clang-wrapper-21.1.8/bin/objdump KERNEL_READELF=/nix/store/isdfmkzcgi3qbi0c1wd5milyh5jydsk5-clang-wrapper-21.1.8/bin/readelf KERNEL_HOSTCC=/nix/store/29qjlshvklnyr67nhpprzgb9igmsfsjj-gcc-wrapper-15.2.0/bin/cc KERNEL_HOSTCXX=/nix/store/29qjlshvklnyr67nhpprzgb9igmsfsjj-gcc-wrapper-15.2.0/bin/c++ KERNEL_HOSTAR=/nix/store/zjraf40s86y3iwhp626b934r5y6ldkbb-binutils-wrapper-2.46/bin/ar KERNEL_HOSTLD=/nix/store/zjraf40s86y3iwhp626b934r5y6ldkbb-binutils-wrapper-2.46/bin/ld KERNEL_ARCH=x86_64 KERNEL_CROSS_COMPILE= KERNEL_CFLAGS_MODULE=-I/nix/store/77jlznmkkvvcd0mi3skhpxk19ngq3h1m-clang-21.1.8-lib/lib/clang/21/include KERNEL_CFLAGS_KERNEL=-I/nix/store/77jlznmkkvvcd0mi3skhpxk19ngq3h1m-clang-21.1.8-lib/lib/clang/21/include KERNEL_LLVM=1 KERNEL_LLVM_IAS=1 KERNEL_CC=/nix/store/m0qfz76na8kk7lbrsp7x6lbnr1rjz8k0-clang-wrapper-21.1.8/bin/clang KERNEL_LD=/nix/store/gxyl0ivb8apfr7mi94w87f2vg1wi6b12-lld-21.1.8/bin/ld.lld KERNEL_HOSTLD=/nix/store/gxyl0ivb8apfr7mi94w87f2vg1wi6b12-lld-21.1.8/bin/ld.lld KERNEL_AR=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-ar KERNEL_HOSTAR=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-ar KERNEL_NM=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-nm KERNEL_STRIP=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-strip KERNEL_OBJCOPY=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-objcopy KERNEL_OBJDUMP=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-objdump KERNEL_READELF=/nix/store/bww222zqg16cvmskgbwqyailj1si6bd3-llvm-21.1.8/bin/llvm-readelf KERNEL_HOSTCC=/nix/store/m0qfz76na8kk7lbrsp7x6lbnr1rjz8k0-clang-wrapper-21.1.8/bin/clang KERNEL_HOSTCXX=/nix/store/m0qfz76na8kk7lbrsp7x6lbnr1rjz8k0-clang-wrapper-21.1.8/bin/clang++ KERNEL_NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING=1 KERNEL_KCFLAGS+=-march=skylake KERNEL_KCFLAGS+=-mtune=skylake KERNEL_KCPPFLAGS+=-march=skylake KERNEL_KCPPFLAGS+=-mtune=skylake KERNEL_KBUILD_OUTPUT=/nix/store/i2qcdh0jrfnm169nb1m8d5kpj1plqbjw-linux-cachyos-lts-lto-6.18.38-dev/lib/modules/6.18.38-cachyos-lto/build
configure: error: invalid variable name: `KERNEL_KCFLAGS+'
```
