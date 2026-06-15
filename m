From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: d2: libgbm in buildInputs without isLinux guard causes evaluation failure on aarch64-darwin
Date: Mon, 15 Jun 2026 20:34:49 +0000
Message-ID: <515101.c4712205350@nixpkgs.nixlore.dev>
In-Reply-To: <515101@nixpkgs.nixlore.dev>
References: <515101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515101#issuecomment-4712205350
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not work for me, I'm running today's version of nixpkgs:

```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/f04hvy1qylrvhpdwqwmpnshcvljf8s1j-nix-info
copying path '/nix/store/f04hvy1qylrvhpdwqwmpnshcvljf8s1j-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/sifilimr8ymj1a7jdpiczmavl233f2bp-source`
```

d2 just fails to build:

```
❯ nix-shell -p d2 --run 'd2 version'
these 4 derivations will be built:
  /nix/store/xjblb8r27y12kgaklp788v7awsajqi0c-libdrm-2.4.133.drv
  /nix/store/i5az3pfq9xf8whyyh3ylp8nbkznnjj7f-mesa-libgbm-26.0.3.drv
  /nix/store/vc9g7xs2226fkca2y5nlh6hz9jvpma25-playwright-browsers.drv
  /nix/store/xhms18r5qhcs0a8xs66r584gin3sbrsg-d2-0.7.1.drv
building '/nix/store/vc9g7xs2226fkca2y5nlh6hz9jvpma25-playwright-browsers.drv'...
building '/nix/store/xjblb8r27y12kgaklp788v7awsajqi0c-libdrm-2.4.133.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/zzh3x1r16i1h7d685hgx5zmfki0phmd4-libdrm-2.4.133.tar.xz
source root is libdrm-2.4.133
setting SOURCE_DATE_EPOCH to timestamp 1777304839 of file "libdrm-2.4.133/xf86drmSL.c"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133 --libdir=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133/lib --libexecdir=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133/libexec --bindir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/bin --sbindir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/sbin --includedir=/nix/store/9113k5cz12x84jrx0mcdggz1la48cdhp-libdrm-2.4.133-dev/include --mandir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/share/man --infodir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/share/info --localedir=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dinstall-test-programs=true -Dcairo-tests=disabled -Dintel=disabled -Domap=disabled -Dvalgrind=disabled -Dtegra=disabled -Detnaviv=disabled
The Meson build system
Version: 1.10.2
Source dir: /nix/var/nix/builds/nix-54703-1847378682/libdrm-2.4.133
Build dir: /nix/var/nix/builds/nix-54703-1847378682/libdrm-2.4.133/build
Build type: native build
Project name: libdrm
Project version: 2.4.133
C compiler for the host machine: clang (clang 21.1.8 "clang version 21.1.8")
C linker for the host machine: clang ld64 956.6
Host machine cpu family: aarch64
Host machine cpu: aarch64

meson.build:38:2: ERROR: Problem encountered: unsupported OS: darwin

A full log can be found at /nix/var/nix/builds/nix-54703-1847378682/libdrm-2.4.133/build/meson-logs/meson-log.txt
error: Cannot build '/nix/store/xjblb8r27y12kgaklp788v7awsajqi0c-libdrm-2.4.133.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin
         /nix/store/9113k5cz12x84jrx0mcdggz1la48cdhp-libdrm-2.4.133-dev
         /nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133
       Last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zzh3x1r16i1h7d685hgx5zmfki0phmd4-libdrm-2.4.133.tar.xz
       > source root is libdrm-2.4.133
       > setting SOURCE_DATE_EPOCH to timestamp 1777304839 of file "libdrm-2.4.133/xf86drmSL.c"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > mesonConfigurePhase flags: --prefix=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133 --libdir=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133/lib --libexecdir=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133/libexec --bindir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/bin --sbindir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/sbin --includedir=/nix/store/9113k5cz12x84jrx0mcdggz1la48cdhp-libdrm-2.4.133-dev/include --mandir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/share/man --infodir=/nix/store/2w0cnibvyzvij4zfn2wdz2qbasykql6g-libdrm-2.4.133-bin/share/info --localedir=/nix/store/n3nw5bksh84i8bffyzk4m88kiwmr04hz-libdrm-2.4.133/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dinstall-test-programs=true -Dcairo-tests=disabled -Dintel=disabled -Domap=disabled -Dvalgrind=disabled -Dtegra=disabled -Detnaviv=disabled
       > The Meson build system
       > Version: 1.10.2
       > Source dir: /nix/var/nix/builds/nix-54703-1847378682/libdrm-2.4.133
       > Build dir: /nix/var/nix/builds/nix-54703-1847378682/libdrm-2.4.133/build
       > Build type: native build
       > Project name: libdrm
       > Project version: 2.4.133
       > C compiler for the host machine: clang (clang 21.1.8 "clang version 21.1.8")
       > C linker for the host machine: clang ld64 956.6
       > Host machine cpu family: aarch64
       > Host machine cpu: aarch64
       >
       > meson.build:38:2: ERROR: Problem encountered: unsupported OS: darwin
       >
       > A full log can be found at /nix/var/nix/builds/nix-54703-1847378682/libdrm-2.4.133/build/meson-logs/meson-log.txt
       For full logs, run:
         nix-store -l /nix/store/xjblb8r27y12kgaklp788v7awsajqi0c-libdrm-2.4.133.drv
error: Cannot build '/nix/store/i5az3pfq9xf8whyyh3ylp8nbkznnjj7f-mesa-libgbm-26.0.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lvaw0z5pld2z7rvml7ax9dh3zvpj0vvb-mesa-libgbm-26.0.3
error: Build failed due to failed dependency
error: Cannot build '/nix/store/xhms18r5qhcs0a8xs66r584gin3sbrsg-d2-0.7.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h2cih746y1b5mz5rpf4rgz9js0pi54fc-d2-0.7.1
error: Build failed due to failed dependency
```

FYI @frantathefranta @pbsds
