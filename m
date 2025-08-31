From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jdk8
Date: Sun, 31 Aug 2025 17:17:35 +0000
Message-ID: <438969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438969
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Trying to build a system derivation with `prismlauncher` fails because `openjdk-8u462-b08` fails to build. One can also substitute `prismlauncher` with `virtualbox` and it will result in the same error.

1. NixOS Unstable setup with `prismlauncher` as an application (such as [my dotfiles](https://github.com/CrumblyLiquid/dotfiles))
2. Build it

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/306461975

### Relevant log output

```console
Output of `nixos-rebuild`

error: builder for '/nix/store/nqh4dhblck2cmgdlw57kpz2k0gg0njjb-openjdk-8u462-b08.drv' failed with exit code 2;
       last 25 log lines:
       > checking for sysroot...
       > checking for toolchain path...
       > checking for extra path...
       > checking where to store configuration... in default location
       > checking what configuration name to use... linux-x86_64-normal-server-release
       > checking for apt-get... no
       > checking for yum... no
       > checking for port... no
       > checking for pkgutil... no
       > checking for pkgadd... no
       > checking for gmake... no
       > checking for make... /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake-4.4.1/bin/make
       > configure: Testing potential make at /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake-4.4.1/bin/make, found using make in PATH
       > configure: Using GNU make 3.81 (or later) at /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake-4.4.1/bin/make (version: GNU Make 4.4.1)
       > checking if find supports -delete... yes
       > checking for unzip... /nix/store/ck4mjrz4rc4cmbmhdniv3djgmrmw9d39-unzip-6.0/bin/unzip
       > checking for zip... /nix/store/fgjjvd4l5xphdpsqszsyc54h6plql4vb-zip-3.0/bin/zip
       > checking for ldd... /nix/store/j941hd82ybw2czd7lgf3xwccmqy9281h-glibc-2.40-66-bin/bin/ldd
       > configure: Will use user supplied tool READELF=readelf AR=ar STRIP=strip NM=nm OBJDUMP=objdump OBJCOPY=objcopy --with-boot-jdk=/nix/store/gym5q1gsi2bxzr06b21zsya2lckf8fvc-temurin-bin-8.0.452 --enable-unlimited-crypto --with-native-debug-symbols=internal --with-stdc++lib=dynamic --with-zlib=system --with-giflib=system --with-update-version=462 --with-build-number=08 --with-milestone=fcs --disable-freetype-bundling
       > checking for READELF... not found
       > configure: error: User supplied tool READELF=readelf AR=ar STRIP=strip NM=nm OBJDUMP=objdump OBJCOPY=objcopy --with-boot-jdk=/nix/store/gym5q1gsi2bxzr06b21zsya2lckf8fvc-temurin-bin-8.0.452 --enable-unlimited-crypto --with-native-debug-symbols=internal --with-stdc++lib=dynamic --with-zlib=system --with-giflib=system --with-update-version=462 --with-build-number=08 --with-milestone=fcs --disable-freetype-bundling does not exist or is not executable
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash all
       > No configurations found for /build/source/! Please run configure to create a configuration.
       > Makefile:55: *** Cannot continue.  Stop.
       For full logs, run:
         nix log /nix/store/nqh4dhblck2cmgdlw57kpz2k0gg0njjb-openjdk-8u462-b08.drv
error: 1 dependencies of derivation '/nix/store/sxjjykzd0sgm5yffjrlsim49a86l520p-prismlauncher-9.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xqwrg15sxxmvddnnszicqagb0ca6x63k-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8nwbp27bwd6a0la1bkn4xnc6db8bgiwh-nixos-system-solid-25.11.20250830.d7600c7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/mnt/triangle/dotfiles#nixosConfigurations."solid".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

Output of `nix log /nix/store/nqh4dhblck2cmgdlw57kpz2k0gg0njjb-openjdk-8u462-b08.drv`

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jrs8ph9y12ddvi797k9grc9g2cbcd1an-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/hc1n1nxn9am1hfnf9wfyr221g1dky6wc-fix-java-home-jdk8.patch
patching file hotspot/src/os/linux/vm/os_linux.cpp
Hunk #1 succeeded at 2428 (offset 124 lines).
applying patch /nix/store/9z4f51q0m7wvjw4vv7gi63812rq6xyfc-read-truststore-from-env-jdk8.patch
patching file jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java
Hunk #1 succeeded at 67 (offset -4 lines).
Hunk #2 succeeded at 131 (offset -2 lines).
Hunk #3 succeeded at 144 (offset -2 lines).
applying patch /nix/store/6k8nwds7ycliaq0yf242gnrrb199p980-currency-date-range-jdk8.patch
patching file jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
Hunk #1 succeeded at 283 (offset 2 lines).
applying patch /nix/store/mi6yabdm4qrxp0kmhw5wndfmmvw391jr-fix-library-path-jdk8.patch
patching file hotspot/src/os/linux/vm/os_linux.cpp
Hunk #1 succeeded at 364 (offset -4 lines).
Hunk #2 succeeded at 433 (offset -4 lines).
applying patch /nix/store/b1a0ka1zclsv7fdfc0kh9fhw48zpc1m7-swing-use-gtk-jdk8.patch
patching file jdk/src/share/classes/javax/swing/UIManager.java
patching script interpreter paths in configure
configure: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp5>
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./common/autoconf/build-aux/>
Updating Autotools / GNU config script to a newer upstream version: ./common/autoconf/build-aux/>
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
configure flags: --prefix=/nix/store/7qy94qal0djlz3rcyprngwqrk2vz8y5c-openjdk-8u462-b08 --bindir>
Running generated-configure.sh
configure: Configuration created at Sun Aug 31 17:02:20 UTC 2025.
configure: configure script generated at timestamp 1716396030.
checking for basename... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/basename
checking for bash... /nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash
checking for cat... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/cat
checking for chmod... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/chmod
checking for cmp... /nix/store/wjd5xfqk2cm55wfkc0nyxlg38d1h17x0-diffutils-3.12/bin/cmp
checking for comm... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/comm
checking for cp... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/cp
checking for cut... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/cut
checking for date... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/date
checking for gdiff... no
checking for diff... /nix/store/wjd5xfqk2cm55wfkc0nyxlg38d1h17x0-diffutils-3.12/bin/diff
checking for dirname... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/dirname
checking for echo... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/echo
checking for expr... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/expr
checking for file... /nix/store/z08sfbfszjqfd52v6ccw35l332rfskz6-file-5.45/bin/file
checking for find... /nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-findutils-4.10.0/bin/find
checking for head... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/head
checking for ln... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/ln
checking for ls... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/ls
checking for mkdir... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/mkdir
checking for mktemp... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/mktemp
checking for mv... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/mv
checking for nawk... no
checking for gawk... /nix/store/0f4bvykzxsjvxh01jh1zai6s5jjlrach-gawk-5.3.2/bin/gawk
checking for printf... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/printf
checking for rm... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/rm
checking for sh... /nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/sh
checking for sort... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/sort
checking for tail... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/tail
checking for tar... /nix/store/wa302h6k7rvrp6mzvq96swdyh3np0cyh-gnutar-1.35/bin/tar
checking for tee... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/tee
checking for touch... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/touch
checking for tr... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/tr
checking for uname... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/uname
checking for uniq... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/uniq
checking for wc... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/wc
checking for which... /nix/store/wn3l5zfyw2vj6ca3a2i9zqz9icfvp12f-which-2.23/bin/which
checking for xargs... /nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-findutils-4.10.0/bin/xargs
checking for gawk... gawk
checking for grep that handles long lines and -e... /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737->
checking for egrep... /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/bin/grep -F
checking for a sed that does not truncate output... /nix/store/i74283mw5bncn16i0zbz0lvvq4sn0q87->
checking for cygpath... no
checking for greadlink... no
checking for readlink... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/readlink
checking for df... /nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/df
checking for SetFile... no
checking for cpio... no
checking for bsdcpio... no
checking for pandoc... no
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking openjdk-build os-cpu... linux-x86_64
checking openjdk-target os-cpu... linux-x86_64
checking compilation type... native
checking for top-level directory... /build/source
checking for presence of closed sources... no
checking if closed source is suppressed (openjdk-only)... no
checking which variant of the JDK to build... normal
checking which interpreter of the JVM to build... template
checking which variants of the JVM to build... server
checking which debug level to use... release
checking for sysroot... 
checking for toolchain path... 
checking for extra path... 
checking where to store configuration... in default location
checking what configuration name to use... linux-x86_64-normal-server-release
checking for apt-get... no
checking for yum... no
checking for port... no
checking for pkgutil... no
checking for pkgadd... no
checking for gmake... no
checking for make... /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake-4.4.1/bin/make
configure: Testing potential make at /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake-4.4.1/b>
configure: Using GNU make 3.81 (or later) at /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake>
checking if find supports -delete... yes
checking for unzip... /nix/store/ck4mjrz4rc4cmbmhdniv3djgmrmw9d39-unzip-6.0/bin/unzip
checking for zip... /nix/store/fgjjvd4l5xphdpsqszsyc54h6plql4vb-zip-3.0/bin/zip
checking for ldd... /nix/store/j941hd82ybw2czd7lgf3xwccmqy9281h-glibc-2.40-66-bin/bin/ldd
configure: Will use user supplied tool READELF=readelf AR=ar STRIP=strip NM=nm OBJDUMP=objdump O>
checking for READELF... not found
configure: error: User supplied tool READELF=readelf AR=ar STRIP=strip NM=nm OBJDUMP=objdump OBJ>
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash all
No configurations found for /build/source/! Please run configure to create a configuration.
Makefile:55: *** Cannot continue.  Stop.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers

@edwtjo @Infinidoge @chayleaf @FliegendeWurst @Infinidoge @tomodachi94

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438969
