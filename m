From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tdarr: Missing dep `libc.musl-x86_64.so.1`
Date: Mon, 04 May 2026 20:40:55 +0000
Message-ID: <516627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516627
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I tried to build tdarr with 
```nix
    users.groups.torrent = { };

    # tdarr ( transcoding manager )
    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "tdarr-server"
        "tdarr-node"
      ];
    services.tdarr = {
      enable = true;
      group = "torrent";
      server = {
        openFirewall = true;
        webUIPort = 8265;
      };
      nodes.main = {
        workers.transcodeGPU = 1;
        workers.transcodeCPU = 1;
      };
    };
```
However it failed to build.
I asked Claude and it said to add 
```nix
      package = pkgs.tdarr.override {
        tdarr-server = pkgs.tdarr-server.overrideAttrs (_: {
          autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
        });
      };
```
This worked

### Steps to reproduce

- add the above nix option
- rebuild

### Expected behaviour

I expect Tdarr to be compiled for my server.

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/zwywniglnl2m9206a9ppk76ijcxc2lxp-nixos-system-nixServer-26.05.20260430.15f4ee4: No such file or directory
rasmus@nixServer:~/nix-config/ > nix log /nix/store/w3gksv6xqb8jkf0iqh3kpk6vcp91gkac-tdarr-server-2.66.01.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ibhyi9hvzcdi7a7w9a5a1rvm03d4d61c-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Copying '/nix/store/hhx94j5mvfqk9ins31j5vd5nb7a9wj8g-Tdarr-Server-Tray.desktop/share/applications/Tdarr Server Tray.desktop' into '/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9>
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.musl.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.glibc.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.glibc.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.glibc.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.musl.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/sqlite3/build/Release/node_sqlite3.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server_Tray
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/pnpm
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/Tdarr_Server_Runtime
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/srcug/rustx/rusty.node
checking for references to /build/ in /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01...
rasmus@nixServer:~/nix-config/ > nix log /nix/store/w3gksv6xqb8jkf0iqh3kpk6vcp91gkac-tdarr-server-2.66.01.drv | cat
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ibhyi9hvzcdi7a7w9a5a1rvm03d4d61c-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Copying '/nix/store/hhx94j5mvfqk9ins31j5vd5nb7a9wj8g-Tdarr-Server-Tray.desktop/share/applications/Tdarr Server Tray.desktop' into '/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/applications'
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.musl.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.glibc.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.glibc.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.glibc.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.musl.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/sqlite3/build/Release/node_sqlite3.node
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server_Tray
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/pnpm
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/Tdarr_Server_Runtime
shrinking /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/srcug/rustx/rusty.node
checking for references to /build/ in /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01...
patching script interpreter paths in /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/thread-stream/test/ts/transpile.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/thread-stream/.husky/pre-commit: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/fastify/integration/test.sh: interpreter directive changed from "#!/usr/bin/bash" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/any-date-parser/scripts/test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/pino/inc-version.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/yarn/bin/yarn: interpreter directive changed from "#!/bin/sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/pino-abstract-transport/.husky/pre-commit: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/build-all.sh: interpreter directive changed from "#!/bin/bash -ue" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash -ue"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/node-gyp/macOS_Catalina_acid_test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/y3yx2ifdbki6vl364da0h9chyv0wbhpc-die-hook/lib'),
          PosixPath('/nix/store/gn9pn9gc0cmnpdhylazfg26lxby30w69-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/bbmg8l5p96038fnyz3n1ihz52fxbn97n-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/ylxhvhhmqblbjlgqv8qdlrxppgq8c6rf-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/vr4sjc5ajni6j76wqkvkx84q141270ak-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/66lksljlljdd5ppgvfk8g89y8xgqcxd7-patchelf-0.15.2/lib'),
          PosixPath('/nix/store/9vv51km72lpngs6aixxplrr3c88q4c3c-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/lib'),
          PosixPath('/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib'),
          PosixPath('/nix/store/fl75ki4bwr8lj8w63c1yr4v3np177sv7-gtk+3-3.24.52-dev/lib'),
          PosixPath('/nix/store/p0bi8sca640fnh7vkc90yvsadd0kahh8-at-spi2-core-2.58.3-dev/lib'),
          PosixPath('/nix/store/6xzs85s04k598dchdp1jmyia35ajwn6l-dbus-1.16.2-dev/lib'),
          PosixPath('/nix/store/yanmwp5f435ing2nbhwa4v0gdmpl2an1-dbus-1.16.2-lib/lib'),
          PosixPath('/nix/store/g6a7agib4hbnvqcny05fk8dfjplw8nkb-dbus-1.16.2/lib'),
          PosixPath('/nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/lib'),
          PosixPath('/nix/store/3yl2s5r3yph88imzbgbdrh8pbs9rcjcs-zlib-1.3.2-dev/lib'),
          PosixPath('/nix/store/ixhlv41i2wpl84xgjcks061dz4yssbg3-zlib-1.3.2/lib'),
          PosixPath('/nix/store/lg8kfrcxy4bcwnlwbfn6x3s48k4aawba-libffi-3.5.2-dev/lib'),
          PosixPath('/nix/store/hyai3q7gvdfppw4ky7s2mvhxvfyp5bh7-libffi-3.5.2/lib'),
          PosixPath('/nix/store/ypj27q94ay0ybq9aa14gk0cxjv9d7z4m-gettext-1.0/lib'),
          PosixPath('/nix/store/5722rfnbamx35h5df4wlvlqrmvmaan7i-glibc-iconv-2.42/lib'),
          PosixPath('/nix/store/b9jcqjd8gnxr87p7wc91lmbyd90kzlc1-glib-2.86.3-bin/lib'),
          PosixPath('/nix/store/zcmsivndca5wmam9nwnbjrm0zkgykwfz-glib-2.86.3/lib'),
          PosixPath('/nix/store/1m694mi7rrighihwxkbgly189xx4m9nd-at-spi2-core-2.58.3/lib'),
          PosixPath('/nix/store/8zhjvm4vixgvg089nn4wv7hhxlp7qg2c-cairo-1.18.4-dev/lib'),
          PosixPath('/nix/store/gjg4aagfcn6r96c73rz4rwbclbdqqc6v-fontconfig-2.17.1-dev/lib'),
          PosixPath('/nix/store/r7bp82svf04jqw3x7wnjlyr951jkf85k-freetype-2.14.2-dev/lib'),
          PosixPath('/nix/store/bh64ycxf96cc4v43m77nszmpvbs0pfv7-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/zj6r42syyswkhrr174bzppj3n7xhq936-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/2amncb4zvr32gm5d2i8m6gz29c02cn61-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/1x1msj33z37b65vlxbs51l7i4j92qn9h-brotli-1.2.0-dev/lib'),
          PosixPath('/nix/store/7ff90dag7i173s49c5m614wny2lpps1l-brotli-1.2.0-lib/lib'),
          PosixPath('/nix/store/mj1k1nsdqr0mp9wsnkg7blgh3xf5wssv-brotli-1.2.0/lib'),
          PosixPath('/nix/store/h176f4dhbcpj4lpf8sn28vdqp1mks5jk-libpng-apng-1.6.56-dev/lib'),
          PosixPath('/nix/store/gsn3vddway3289p6mzy5shd1paly8dp4-libpng-apng-1.6.56/lib'),
          PosixPath('/nix/store/zr22ggqbv79yv4y4wv06r4grla9h59yx-freetype-2.14.2/lib'),
          PosixPath('/nix/store/v18drszzvspk1wlq06r68nxgpn2b4cvd-fontconfig-2.17.1-bin/lib'),
          PosixPath('/nix/store/bg6ms0vw071g1fdbx2my6bbzsk62p6vd-fontconfig-2.17.1-lib/lib'),
          PosixPath('/nix/store/hywlq1sf1prbyrhqwf2sbamazp1hghk1-pixman-0.46.4/lib'),
          PosixPath('/nix/store/1kx6y7spy0q6372hqrvib7mw21gaq5bq-libxext-1.3.7-dev/lib'),
          PosixPath('/nix/store/mvyxqkpyj2mgymljzj9bqi9bmz7ca5fk-xorgproto-2025.1/lib'),
          PosixPath('/nix/store/hd6i8dzybk2jqwqh6frarw30w15yqq9b-libxau-1.0.12-dev/lib'),
          PosixPath('/nix/store/2krkc90x3ch0mgkk48fxlglq14nqapdr-libxau-1.0.12/lib'),
          PosixPath('/nix/store/n1ykqk7ibmp4h5r4x5fng4cn9wjlgj9y-libxext-1.3.7/lib'),
          PosixPath('/nix/store/94m0129pm3jlbg4fj8py92j1vi870m9c-libxrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/4303g76pqhl7r8a2xvci0b4bj47bfbjz-libx11-1.8.13-dev/lib'),
          PosixPath('/nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib'),
          PosixPath('/nix/store/dwavjjnzjmp7901n2s61kw40qw8c5rfc-libxrender-0.9.12/lib'),
          PosixPath('/nix/store/x44m80ahg51pz32dr0j39yzsr7bn7d5v-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/fc1g44pg3i10wfzh3gb4m54pfgclsn76-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/hgvr4xvcqm4a06rq5scgcy6nlk5q89gd-cairo-1.18.4/lib'),
          PosixPath('/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/lib'),
          PosixPath('/nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib'),
          PosixPath('/nix/store/d0kzxdq2y28b84jw0jqkjb6ypsrjp19x-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/9srjnld6mqyrw99v6ds2ipz44h12cj44-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/53i0wb0l7zs8gm6mv3df3yqvmmg23kk3-gdk-pixbuf-2.44.5-dev/lib'),
          PosixPath('/nix/store/ankisnmp03gzp9m0z4bqy1i2ar23wb48-libtiff-4.7.1-dev/lib'),
          PosixPath('/nix/store/cbdy1d44cqa9j7x0ga72dqsk4p49ih70-libtiff-4.7.1-bin/lib'),
          PosixPath('/nix/store/6w9m0a1v9kx40q341wq4y337s8csqhyn-libtiff-4.7.1/lib'),
          PosixPath('/nix/store/b63lk3n7piwf7a790c4cy0zinqi184fs-libjpeg-turbo-3.1.4-dev/lib'),
          PosixPath('/nix/store/v70k3ch8rcw9b0la3axqb34dkyxqnx2s-libjpeg-turbo-3.1.4-bin/lib'),
          PosixPath('/nix/store/lsln4vpc8spwmb96vjjmg4yd0krd2r7c-libjpeg-turbo-3.1.4/lib'),
          PosixPath('/nix/store/pkyvhnszc7h5nncashff6xqykb7d20zx-gdk-pixbuf-2.44.5/lib'),
          PosixPath('/nix/store/9kng62z4a2afxcs2kpfl8lkb1w0j4wh7-gsettings-desktop-schemas-49.1/lib'),
          PosixPath('/nix/store/07rdpwd0gxa48k7p7p9mk6h0s0p5zknc-libice-1.1.2-dev/lib'),
          PosixPath('/nix/store/qhw8zihdm481cvia6pd0kl2fmqk9mr2k-libice-1.1.2/lib'),
          PosixPath('/nix/store/sl65d0g3k4f6v5w7xclx334zzcj1w533-libsm-1.2.6-dev/lib'),
          PosixPath('/nix/store/wnmwabsnj34j46c579y0ypc29xjfxjwf-libsm-1.2.6/lib'),
          PosixPath('/nix/store/qfim6c146wnyszb7ij8cfx7glagx2m1a-libxcomposite-0.4.7-dev/lib'),
          PosixPath('/nix/store/8bx5rrc94g1wl124n13gk5vrprpbrxn1-libxfixes-6.0.2-dev/lib'),
          PosixPath('/nix/store/b47r32di2p2alprjnylsk9wg3m2gjd21-libxfixes-6.0.2/lib'),
          PosixPath('/nix/store/x0cqnqvf0v9lain5bkkkq11f0089whvr-libxcomposite-0.4.7/lib'),
          PosixPath('/nix/store/71ic50c2k9c7rw7r8vdas795bh5fg4sz-libxcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/917cm887c5gz2c56ihys80mf2g8fkjj0-libxcursor-1.2.3/lib'),
          PosixPath('/nix/store/x6j441mf1j700rkl09gaf89gfwh69aac-libxdamage-1.1.7-dev/lib'),
          PosixPath('/nix/store/j2mxvm7bpxgdbmxhcw2fgvli7x5g8brd-libxdamage-1.1.7/lib'),
          PosixPath('/nix/store/gs34fdhbiw5ndp1akqbib2zsry53vi13-libxi-1.8.2-dev/lib'),
          PosixPath('/nix/store/wnl69g3p3cb415xxxz09hfvrj624fg18-libxi-1.8.2/lib'),
          PosixPath('/nix/store/awl6y26rcckvvk4gb8qi7h7x12k5c397-libxrandr-1.5.5-dev/lib'),
          PosixPath('/nix/store/8crm1m4x7xqq7nsp9p1war9scj2pjry3-libxrandr-1.5.5/lib'),
          PosixPath('/nix/store/kdsp5nlyl57gkjpjjqz95k82nyqix906-pango-1.57.0-dev/lib'),
          PosixPath('/nix/store/ndr1qrjb4y4p66b51sf49x95mymmvr2l-harfbuzz-12.3.0-dev/lib'),
          PosixPath('/nix/store/6fbbmfpp3j9yd8yi4g1j2ajy987splhi-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/qik1sfr8z8w4ffrd21yv76z2nvwyhmn5-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/rpd86021fc7q0mnzjrbcdnyi62qarql9-harfbuzz-12.3.0/lib'),
          PosixPath('/nix/store/j2r44pjin96fxrw98i213yrpsvnmx1d6-libxft-2.3.9-dev/lib'),
          PosixPath('/nix/store/fhzi4zq4hy8hn2kywj06fbkcrha48291-libxft-2.3.9/lib'),
          PosixPath('/nix/store/vn77llca810az32d5nb0h0w7z92nrvqx-pango-1.57.0-bin/lib'),
          PosixPath('/nix/store/w73ablb6d6j34k70h1m60lmdl7whnmik-pango-1.57.0/lib'),
          PosixPath('/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/lzy227gr54781r8nwws22cw95rl3ji9k-wayland-1.24.0-dev/lib'),
          PosixPath('/nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib'),
          PosixPath('/nix/store/w3ahgf2xpf3b67mg74n68xy0k1hq76fv-wayland-protocols-1.48/lib'),
          PosixPath('/nix/store/dwhvd3z5vqh6rb41q4k4awzc2n89dx5k-libxinerama-1.1.6-dev/lib'),
          PosixPath('/nix/store/lf8zr1p4x09ws3kk9szzs48ixivw084s-libxinerama-1.1.6/lib'),
          PosixPath('/nix/store/g4hxm4rk504vm7py42h4m0309j98da71-cups-2.4.16-dev/lib'),
          PosixPath('/nix/store/jzm7j0y2ph7dc1bdfdwdaa653b9mr3m8-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/1agm3iac17cykdmabxck60vwk5sjk4wc-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/7cyfjdf16s9fwny90wa7ybdmpbq5fgd4-cups-2.4.16-lib/lib'),
          PosixPath('/nix/store/82ijqnr2xdzw65vsbjvgcbb7s0xrzh81-cups-2.4.16/lib'),
          PosixPath('/nix/store/8ycx83hg9ba53hmlgq9qcfnm5yikd70j-gtk+3-3.24.52/lib'),
          PosixPath('/nix/store/giw9khg66vyr3yhzcz0ixlss77sjiva0-libayatana-appindicator-0.5.92-dev/lib'),
          PosixPath('/nix/store/xyl4f0g9jba8pkyaff9np5xhjcqc79r2-libayatana-indicator-0.9.4/lib'),
          PosixPath('/nix/store/6wssx4bhri9b6rm8j641dbxcjhgjhmzb-ayatana-ido-0.10.4/lib'),
          PosixPath('/nix/store/9v0g64y076wd5y4xnjl8j9f1rsl644fq-libdbusmenu-gtk3-16.04.0/lib'),
          PosixPath('/nix/store/mvn3i2k90277mxsca1g3fzq6n5p27zaq-libayatana-appindicator-0.5.92/lib'),
          PosixPath('/nix/store/s11qidhaq78zrwnd6jc2plxhbmv6y9b9-libxkbcommon-1.13.1-dev/lib'),
          PosixPath('/nix/store/0c0xdj7xpilqfy2p33l1jm407f01652w-libxkbcommon-1.13.1/lib'),
          PosixPath('/nix/store/ind838l07r4zgccwhl0vmg45z94vs0fj-mesa-26.0.5/lib'),
          PosixPath('/nix/store/hsj8iqkncsrph18f0ayfmq0qlw7zv7jx-tesseract-4.1.3/lib'),
          PosixPath('/nix/store/lz4sn0n9cf9kgspvi4c89n7kbsa6fz6m-leptonica-1.87.0/lib'),
          PosixPath('/nix/store/ri2vvwy20sisdj6mcxs6kwznccjzx5i0-gobject-introspection-wrapped-1.86.0-dev/lib'),
          PosixPath('/nix/store/5nb4gmfcflsqssrfv6b92pvgc43yxwgc-gobject-introspection-wrapped-1.86.0/lib'),
          PosixPath('/nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/lib'),
          PosixPath('/nix/store/605d4amjdqlc96g68rgrifsh2ldsvfr4-gobject-introspection-1.86.0/lib'),
          PosixPath('/nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/y3yx2ifdbki6vl364da0h9chyv0wbhpc-die-hook/lib'),
          PosixPath('/nix/store/gn9pn9gc0cmnpdhylazfg26lxby30w69-copy-desktop-items-hook/lib'),
          PosixPath('/nix/store/bbmg8l5p96038fnyz3n1ihz52fxbn97n-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/ylxhvhhmqblbjlgqv8qdlrxppgq8c6rf-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/vr4sjc5ajni6j76wqkvkx84q141270ak-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/66lksljlljdd5ppgvfk8g89y8xgqcxd7-patchelf-0.15.2/lib'),
          PosixPath('/nix/store/9vv51km72lpngs6aixxplrr3c88q4c3c-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/lib'),
          PosixPath('/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/lib'),
          PosixPath('/nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib'),
          PosixPath('/nix/store/fl75ki4bwr8lj8w63c1yr4v3np177sv7-gtk+3-3.24.52-dev/lib'),
          PosixPath('/nix/store/p0bi8sca640fnh7vkc90yvsadd0kahh8-at-spi2-core-2.58.3-dev/lib'),
          PosixPath('/nix/store/6xzs85s04k598dchdp1jmyia35ajwn6l-dbus-1.16.2-dev/lib'),
          PosixPath('/nix/store/yanmwp5f435ing2nbhwa4v0gdmpl2an1-dbus-1.16.2-lib/lib'),
          PosixPath('/nix/store/g6a7agib4hbnvqcny05fk8dfjplw8nkb-dbus-1.16.2/lib'),
          PosixPath('/nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/lib'),
          PosixPath('/nix/store/3yl2s5r3yph88imzbgbdrh8pbs9rcjcs-zlib-1.3.2-dev/lib'),
          PosixPath('/nix/store/ixhlv41i2wpl84xgjcks061dz4yssbg3-zlib-1.3.2/lib'),
          PosixPath('/nix/store/lg8kfrcxy4bcwnlwbfn6x3s48k4aawba-libffi-3.5.2-dev/lib'),
          PosixPath('/nix/store/hyai3q7gvdfppw4ky7s2mvhxvfyp5bh7-libffi-3.5.2/lib'),
          PosixPath('/nix/store/ypj27q94ay0ybq9aa14gk0cxjv9d7z4m-gettext-1.0/lib'),
          PosixPath('/nix/store/5722rfnbamx35h5df4wlvlqrmvmaan7i-glibc-iconv-2.42/lib'),
          PosixPath('/nix/store/b9jcqjd8gnxr87p7wc91lmbyd90kzlc1-glib-2.86.3-bin/lib'),
          PosixPath('/nix/store/zcmsivndca5wmam9nwnbjrm0zkgykwfz-glib-2.86.3/lib'),
          PosixPath('/nix/store/1m694mi7rrighihwxkbgly189xx4m9nd-at-spi2-core-2.58.3/lib'),
          PosixPath('/nix/store/8zhjvm4vixgvg089nn4wv7hhxlp7qg2c-cairo-1.18.4-dev/lib'),
          PosixPath('/nix/store/gjg4aagfcn6r96c73rz4rwbclbdqqc6v-fontconfig-2.17.1-dev/lib'),
          PosixPath('/nix/store/r7bp82svf04jqw3x7wnjlyr951jkf85k-freetype-2.14.2-dev/lib'),
          PosixPath('/nix/store/bh64ycxf96cc4v43m77nszmpvbs0pfv7-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/zj6r42syyswkhrr174bzppj3n7xhq936-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/2amncb4zvr32gm5d2i8m6gz29c02cn61-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/1x1msj33z37b65vlxbs51l7i4j92qn9h-brotli-1.2.0-dev/lib'),
          PosixPath('/nix/store/7ff90dag7i173s49c5m614wny2lpps1l-brotli-1.2.0-lib/lib'),
          PosixPath('/nix/store/mj1k1nsdqr0mp9wsnkg7blgh3xf5wssv-brotli-1.2.0/lib'),
          PosixPath('/nix/store/h176f4dhbcpj4lpf8sn28vdqp1mks5jk-libpng-apng-1.6.56-dev/lib'),
          PosixPath('/nix/store/gsn3vddway3289p6mzy5shd1paly8dp4-libpng-apng-1.6.56/lib'),
          PosixPath('/nix/store/zr22ggqbv79yv4y4wv06r4grla9h59yx-freetype-2.14.2/lib'),
          PosixPath('/nix/store/v18drszzvspk1wlq06r68nxgpn2b4cvd-fontconfig-2.17.1-bin/lib'),
          PosixPath('/nix/store/bg6ms0vw071g1fdbx2my6bbzsk62p6vd-fontconfig-2.17.1-lib/lib'),
          PosixPath('/nix/store/hywlq1sf1prbyrhqwf2sbamazp1hghk1-pixman-0.46.4/lib'),
          PosixPath('/nix/store/1kx6y7spy0q6372hqrvib7mw21gaq5bq-libxext-1.3.7-dev/lib'),
          PosixPath('/nix/store/mvyxqkpyj2mgymljzj9bqi9bmz7ca5fk-xorgproto-2025.1/lib'),
          PosixPath('/nix/store/hd6i8dzybk2jqwqh6frarw30w15yqq9b-libxau-1.0.12-dev/lib'),
          PosixPath('/nix/store/2krkc90x3ch0mgkk48fxlglq14nqapdr-libxau-1.0.12/lib'),
          PosixPath('/nix/store/n1ykqk7ibmp4h5r4x5fng4cn9wjlgj9y-libxext-1.3.7/lib'),
          PosixPath('/nix/store/94m0129pm3jlbg4fj8py92j1vi870m9c-libxrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/4303g76pqhl7r8a2xvci0b4bj47bfbjz-libx11-1.8.13-dev/lib'),
          PosixPath('/nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib'),
          PosixPath('/nix/store/dwavjjnzjmp7901n2s61kw40qw8c5rfc-libxrender-0.9.12/lib'),
          PosixPath('/nix/store/x44m80ahg51pz32dr0j39yzsr7bn7d5v-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/fc1g44pg3i10wfzh3gb4m54pfgclsn76-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/hgvr4xvcqm4a06rq5scgcy6nlk5q89gd-cairo-1.18.4/lib'),
          PosixPath('/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/lib'),
          PosixPath('/nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib'),
          PosixPath('/nix/store/d0kzxdq2y28b84jw0jqkjb6ypsrjp19x-fribidi-1.0.16-dev/lib'),
          PosixPath('/nix/store/9srjnld6mqyrw99v6ds2ipz44h12cj44-fribidi-1.0.16/lib'),
          PosixPath('/nix/store/53i0wb0l7zs8gm6mv3df3yqvmmg23kk3-gdk-pixbuf-2.44.5-dev/lib'),
          PosixPath('/nix/store/ankisnmp03gzp9m0z4bqy1i2ar23wb48-libtiff-4.7.1-dev/lib'),
          PosixPath('/nix/store/cbdy1d44cqa9j7x0ga72dqsk4p49ih70-libtiff-4.7.1-bin/lib'),
          PosixPath('/nix/store/6w9m0a1v9kx40q341wq4y337s8csqhyn-libtiff-4.7.1/lib'),
          PosixPath('/nix/store/b63lk3n7piwf7a790c4cy0zinqi184fs-libjpeg-turbo-3.1.4-dev/lib'),
          PosixPath('/nix/store/v70k3ch8rcw9b0la3axqb34dkyxqnx2s-libjpeg-turbo-3.1.4-bin/lib'),
          PosixPath('/nix/store/lsln4vpc8spwmb96vjjmg4yd0krd2r7c-libjpeg-turbo-3.1.4/lib'),
          PosixPath('/nix/store/pkyvhnszc7h5nncashff6xqykb7d20zx-gdk-pixbuf-2.44.5/lib'),
          PosixPath('/nix/store/9kng62z4a2afxcs2kpfl8lkb1w0j4wh7-gsettings-desktop-schemas-49.1/lib'),
          PosixPath('/nix/store/07rdpwd0gxa48k7p7p9mk6h0s0p5zknc-libice-1.1.2-dev/lib'),
          PosixPath('/nix/store/qhw8zihdm481cvia6pd0kl2fmqk9mr2k-libice-1.1.2/lib'),
          PosixPath('/nix/store/sl65d0g3k4f6v5w7xclx334zzcj1w533-libsm-1.2.6-dev/lib'),
          PosixPath('/nix/store/wnmwabsnj34j46c579y0ypc29xjfxjwf-libsm-1.2.6/lib'),
          PosixPath('/nix/store/qfim6c146wnyszb7ij8cfx7glagx2m1a-libxcomposite-0.4.7-dev/lib'),
          PosixPath('/nix/store/8bx5rrc94g1wl124n13gk5vrprpbrxn1-libxfixes-6.0.2-dev/lib'),
          PosixPath('/nix/store/b47r32di2p2alprjnylsk9wg3m2gjd21-libxfixes-6.0.2/lib'),
          PosixPath('/nix/store/x0cqnqvf0v9lain5bkkkq11f0089whvr-libxcomposite-0.4.7/lib'),
          PosixPath('/nix/store/71ic50c2k9c7rw7r8vdas795bh5fg4sz-libxcursor-1.2.3-dev/lib'),
          PosixPath('/nix/store/917cm887c5gz2c56ihys80mf2g8fkjj0-libxcursor-1.2.3/lib'),
          PosixPath('/nix/store/x6j441mf1j700rkl09gaf89gfwh69aac-libxdamage-1.1.7-dev/lib'),
          PosixPath('/nix/store/j2mxvm7bpxgdbmxhcw2fgvli7x5g8brd-libxdamage-1.1.7/lib'),
          PosixPath('/nix/store/gs34fdhbiw5ndp1akqbib2zsry53vi13-libxi-1.8.2-dev/lib'),
          PosixPath('/nix/store/wnl69g3p3cb415xxxz09hfvrj624fg18-libxi-1.8.2/lib'),
          PosixPath('/nix/store/awl6y26rcckvvk4gb8qi7h7x12k5c397-libxrandr-1.5.5-dev/lib'),
          PosixPath('/nix/store/8crm1m4x7xqq7nsp9p1war9scj2pjry3-libxrandr-1.5.5/lib'),
          PosixPath('/nix/store/kdsp5nlyl57gkjpjjqz95k82nyqix906-pango-1.57.0-dev/lib'),
          PosixPath('/nix/store/ndr1qrjb4y4p66b51sf49x95mymmvr2l-harfbuzz-12.3.0-dev/lib'),
          PosixPath('/nix/store/6fbbmfpp3j9yd8yi4g1j2ajy987splhi-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/qik1sfr8z8w4ffrd21yv76z2nvwyhmn5-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/rpd86021fc7q0mnzjrbcdnyi62qarql9-harfbuzz-12.3.0/lib'),
          PosixPath('/nix/store/j2r44pjin96fxrw98i213yrpsvnmx1d6-libxft-2.3.9-dev/lib'),
          PosixPath('/nix/store/fhzi4zq4hy8hn2kywj06fbkcrha48291-libxft-2.3.9/lib'),
          PosixPath('/nix/store/vn77llca810az32d5nb0h0w7z92nrvqx-pango-1.57.0-bin/lib'),
          PosixPath('/nix/store/w73ablb6d6j34k70h1m60lmdl7whnmik-pango-1.57.0/lib'),
          PosixPath('/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/lzy227gr54781r8nwws22cw95rl3ji9k-wayland-1.24.0-dev/lib'),
          PosixPath('/nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib'),
          PosixPath('/nix/store/w3ahgf2xpf3b67mg74n68xy0k1hq76fv-wayland-protocols-1.48/lib'),
          PosixPath('/nix/store/dwhvd3z5vqh6rb41q4k4awzc2n89dx5k-libxinerama-1.1.6-dev/lib'),
          PosixPath('/nix/store/lf8zr1p4x09ws3kk9szzs48ixivw084s-libxinerama-1.1.6/lib'),
          PosixPath('/nix/store/g4hxm4rk504vm7py42h4m0309j98da71-cups-2.4.16-dev/lib'),
          PosixPath('/nix/store/jzm7j0y2ph7dc1bdfdwdaa653b9mr3m8-gmp-with-cxx-6.3.0-dev/lib'),
          PosixPath('/nix/store/1agm3iac17cykdmabxck60vwk5sjk4wc-gmp-with-cxx-6.3.0/lib'),
          PosixPath('/nix/store/7cyfjdf16s9fwny90wa7ybdmpbq5fgd4-cups-2.4.16-lib/lib'),
          PosixPath('/nix/store/82ijqnr2xdzw65vsbjvgcbb7s0xrzh81-cups-2.4.16/lib'),
          PosixPath('/nix/store/8ycx83hg9ba53hmlgq9qcfnm5yikd70j-gtk+3-3.24.52/lib'),
          PosixPath('/nix/store/giw9khg66vyr3yhzcz0ixlss77sjiva0-libayatana-appindicator-0.5.92-dev/lib'),
          PosixPath('/nix/store/xyl4f0g9jba8pkyaff9np5xhjcqc79r2-libayatana-indicator-0.9.4/lib'),
          PosixPath('/nix/store/6wssx4bhri9b6rm8j641dbxcjhgjhmzb-ayatana-ido-0.10.4/lib'),
          PosixPath('/nix/store/9v0g64y076wd5y4xnjl8j9f1rsl644fq-libdbusmenu-gtk3-16.04.0/lib'),
          PosixPath('/nix/store/mvn3i2k90277mxsca1g3fzq6n5p27zaq-libayatana-appindicator-0.5.92/lib'),
          PosixPath('/nix/store/s11qidhaq78zrwnd6jc2plxhbmv6y9b9-libxkbcommon-1.13.1-dev/lib'),
          PosixPath('/nix/store/0c0xdj7xpilqfy2p33l1jm407f01652w-libxkbcommon-1.13.1/lib'),
          PosixPath('/nix/store/ind838l07r4zgccwhl0vmg45z94vs0fj-mesa-26.0.5/lib'),
          PosixPath('/nix/store/hsj8iqkncsrph18f0ayfmq0qlw7zv7jx-tesseract-4.1.3/lib'),
          PosixPath('/nix/store/lz4sn0n9cf9kgspvi4c89n7kbsa6fz6m-leptonica-1.87.0/lib'),
          PosixPath('/nix/store/ri2vvwy20sisdj6mcxs6kwznccjzx5i0-gobject-introspection-wrapped-1.86.0-dev/lib'),
          PosixPath('/nix/store/5nb4gmfcflsqssrfv6b92pvgc43yxwgc-gobject-introspection-wrapped-1.86.0/lib'),
          PosixPath('/nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/lib'),
          PosixPath('/nix/store/605d4amjdqlc96g68rgrifsh2ldsvfr4-gobject-introspection-1.86.0/lib')],
 'paths': [PosixPath('/nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01')],
 'preserve_origin': False,
 'recursive': True,
 'runtime_dependencies': [],
 'structured_logs': False}
setting interpreter of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server
setting interpreter of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server_Tray
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/Tdarr_Server_Tray
    libEGL.so.1 -> found: /nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib
    libwayland-egl.so.1 -> found: /nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib
    libwayland-client.so.0 -> found: /nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib
    libwayland-cursor.so.0 -> found: /nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib
    libxkbcommon-x11.so.0 -> found: /nix/store/0c0xdj7xpilqfy2p33l1jm407f01652w-libxkbcommon-1.13.1/lib
    libxkbcommon.so.0 -> found: /nix/store/0c0xdj7xpilqfy2p33l1jm407f01652w-libxkbcommon-1.13.1/lib
    libX11-xcb.so.1 -> found: /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib
    libX11.so.6 -> found: /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib
    libXcursor.so.1 -> found: /nix/store/917cm887c5gz2c56ihys80mf2g8fkjj0-libxcursor-1.2.3/lib
    libXfixes.so.3 -> found: /nix/store/b47r32di2p2alprjnylsk9wg3m2gjd21-libxfixes-6.0.2/lib
    libayatana-appindicator3.so.1 -> found: /nix/store/mvn3i2k90277mxsca1g3fzq6n5p27zaq-libayatana-appindicator-0.5.92/lib
    libgtk-3.so.0 -> found: /nix/store/8ycx83hg9ba53hmlgq9qcfnm5yikd70j-gtk+3-3.24.52/lib
    libgobject-2.0.so.0 -> found: /nix/store/zcmsivndca5wmam9nwnbjrm0zkgykwfz-glib-2.86.3/lib
    libglib-2.0.so.0 -> found: /nix/store/zcmsivndca5wmam9nwnbjrm0zkgykwfz-glib-2.86.3/lib
setting RPATH to: /nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib:/nix/store/ysbyz6zabjcg078ssp4l58mhgbr57pbz-wayland-1.24.0/lib:/nix/store/0c0xdj7xpilqfy2p33l1jm407f01652w-libxkbcommon-1.13.1/lib:/nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib:/nix/store/917cm887c5gz2c56ihys80mf2g8fkjj0-libxcursor-1.2.3/lib:/nix/store/b47r32di2p2alprjnylsk9wg3m2gjd21-libxfixes-6.0.2/lib:/nix/store/mvn3i2k90277mxsca1g3fzq6n5p27zaq-libayatana-appindicator-0.5.92/lib:/nix/store/8ycx83hg9ba53hmlgq9qcfnm5yikd70j-gtk+3-3.24.52/lib:/nix/store/zcmsivndca5wmam9nwnbjrm0zkgykwfz-glib-2.86.3/lib
setting interpreter of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/pnpm
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/pnpm
    libstdc++.so.6 -> found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/Tdarr_Server_Runtime
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/runtime/Tdarr_Server_Runtime
    libstdc++.so.6 -> found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/srcug/rustx/rusty.node
    libgcc_s.so.1 -> found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/sqlite3/build/Release/node_sqlite3.node
    libstdc++.so.6 -> found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
skipping /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.glibc.node because its architecture (ARM) differs from target (x64)
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.glibc.node
    libstdc++.so.6 -> found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
    libstdc++.so.6 -> found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
    libc.musl-x86_64.so.1 -> not found!
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
skipping /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.glibc.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.musl.node because its architecture (AArch64) differs from target (x64)
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/2mn15asmvsr07l9qn3pcphjbca30h9il-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.85, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@Mistyttm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516627
