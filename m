From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: niri
Date: Sun, 26 Jul 2026 14:40:56 +0000
Message-ID: <545976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545976
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```sh
nix build github:NixOS/nixpkgs/e013e5eff0ac901bac2e9c85d860bcc3ae53fd31#legacyPackages.x86_64-linux.niri
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339302984

### Relevant log output
```console
> nix build github:NixOS/nixpkgs/e013e5eff0ac901bac2e9c85d860bcc3ae53fd31#legacyPackages.x86_64-linux.niri
niri> Using versionCheckHook
niri> Running phase: unpackPhase
niri> unpacking source archive /nix/store/bazsf2g3j9imcrqrw18p3zn9911s7lfm-source
niri> source root is source
niri> Executing cargoSetupPostUnpackHook
niri> Finished cargoSetupPostUnpackHook
niri> Running phase: patchPhase
niri> patching script interpreter paths in resources/niri-session
niri> resources/niri-session: interpreter directive changed from "#!/bin/sh" to "/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/sh"
niri> Executing cargoSetupPostPatchHook
niri> Validating consistency between /build/source/Cargo.lock and /build/niri-26.04-vendor/Cargo.lock
niri> Finished cargoSetupPostPatchHook
niri> Running phase: updateAutotoolsGnuConfigScriptsPhase
niri> Running phase: configurePhase
niri> Running phase: buildPhase
niri> Executing cargoBuildHook
niri> cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --features=dbus\,xdp-gnome-screencast\,systemd
niri>    Compiling proc-macro2 v1.0.106
niri>    Compiling quote v1.0.45
niri>    Compiling unicode-ident v1.0.24
niri>    Compiling libc v0.2.185
niri>    Compiling pkg-config v0.3.33
niri>    Compiling winnow v1.0.1
niri>    Compiling toml_datetime v1.1.1+spec-1.1.0
niri>    Compiling cfg-if v1.0.4
niri>    Compiling bitflags v2.11.1
niri>    Compiling heck v0.5.0
niri>    Compiling target-lexicon v0.13.3
niri>    Compiling once_cell v1.21.4
niri>    Compiling serde_spanned v1.1.1
niri>    Compiling autocfg v1.5.0
niri>    Compiling smallvec v1.15.1
niri>    Compiling version-compare v0.2.1
niri>    Compiling memchr v2.8.0
niri>    Compiling rustix v1.1.4
niri>    Compiling shlex v1.3.0
niri>    Compiling linux-raw-sys v0.12.1
niri>    Compiling version_check v0.9.5
niri>    Compiling serde_core v1.0.228
niri>    Compiling find-msvc-tools v0.1.9
niri>    Compiling log v0.4.29
niri>    Compiling pin-project-lite v0.2.17
niri>    Compiling serde v1.0.228
niri>    Compiling hashbrown v0.17.0
niri>    Compiling cc v1.2.60
niri>    Compiling equivalent v1.0.2
niri>    Compiling slab v0.4.12
niri>    Compiling futures-core v0.3.32
niri>    Compiling futures-io v0.3.32
niri>    Compiling libloading v0.8.9
niri>    Compiling crossbeam-utils v0.8.21
niri>    Compiling winnow v0.7.15
niri>    Compiling parking v2.2.1
niri>    Compiling fastrand v2.4.1
niri>    Compiling scoped-tls v1.0.1
niri>    Compiling downcast-rs v1.2.1
niri>    Compiling dlib v0.5.3
niri>    Compiling tracing-core v0.1.36
niri>    Compiling cfg_aliases v0.2.1
niri>    Compiling glob v0.3.3
niri>    Compiling thiserror v1.0.69
niri>    Compiling async-task v4.7.1
niri>    Compiling endi v1.1.1
niri>    Compiling memoffset v0.9.1
niri>    Compiling futures-lite v2.6.1
niri>    Compiling minimal-lexical v0.2.1
niri>    Compiling regex-syntax v0.8.10
niri>    Compiling quick-xml v0.39.2
niri>    Compiling wayland-sys v0.31.11
niri>    Compiling getrandom v0.3.4
niri>    Compiling wayland-client v0.31.14
niri>    Compiling cfg-expr v0.20.7
niri>    Compiling indexmap v2.14.0
niri>    Compiling zerocopy v0.8.48
niri>    Compiling clang-sys v1.8.1
niri>    Compiling concurrent-queue v2.5.0
niri>    Compiling nom v7.1.3
niri>    Compiling syn v2.0.117
niri>    Compiling event-listener v5.4.1
niri>    Compiling async-io v2.6.0
niri>    Compiling unicode-width v0.2.2
niri>    Compiling rustix v0.38.44
niri>    Compiling anstyle v1.0.14
niri>    Compiling toml_parser v1.1.2+spec-1.1.0
niri>    Compiling event-listener-strategy v0.5.4
niri>    Compiling bindgen v0.72.1
niri>    Compiling either v1.15.0
niri>    Compiling annotate-snippets v0.11.5
niri>    Compiling rustc-hash v2.1.2
niri>    Compiling itertools v0.13.0
niri>    Compiling linux-raw-sys v0.4.15
niri>    Compiling libm v0.2.16
niri>    Compiling async-channel v2.5.0
niri>    Compiling num-traits v0.2.19
niri>    Compiling wayland-scanner v0.31.10
niri>    Compiling typenum v1.19.0
niri>    Compiling atomic-waker v1.1.2
niri>    Compiling piper v0.2.5
niri>    Compiling async-lock v3.4.2
niri>    Compiling toml v1.1.2+spec-1.1.0
niri>    Compiling toml_edit v0.25.11+spec-1.1.0
niri>    Compiling regex-automata v0.4.14
niri>    Compiling wayland-backend v0.3.15
niri>    Compiling generic-array v0.14.7
niri>    Compiling ahash v0.8.12
niri>    Compiling system-deps v7.0.8
niri>    Compiling errno v0.3.14
niri>    Compiling uncased v0.9.10
niri>    Compiling drm-fourcc v2.2.0
niri>    Compiling signal-hook-registry v1.4.8
niri>    Compiling drm-sys v0.8.1
niri>    Compiling utf8parse v0.2.2
niri>    Compiling futures-task v0.3.32
niri>    Compiling anstyle-parse v1.0.0
niri>    Compiling blocking v1.6.2
niri>    Compiling proc-macro-crate v3.5.0
niri>    Compiling async-broadcast v0.7.2
niri>    Compiling async-executor v1.14.0
niri>    Compiling ordered-stream v0.2.0
niri>    Compiling cexpr v0.6.0
niri>    Compiling linux-raw-sys v0.9.4
niri>    Compiling anstyle-query v1.1.5
niri>    Compiling thiserror v2.0.18
niri>    Compiling khronos_api v3.1.0
niri>    Compiling is_terminal_polyfill v1.70.2
niri>    Compiling hex v0.4.3
niri>    Compiling colorchoice v1.0.5
niri>    Compiling anstream v1.0.0
niri>    Compiling is-terminal v0.4.17
niri>    Compiling uuid v1.23.1
niri>    Compiling libudev-sys v0.1.4
niri>    Compiling proc-macro-error-attr v1.0.4
niri>    Compiling glib-sys v0.21.5
niri>    Compiling gobject-sys v0.21.5
niri>    Compiling gio-sys v0.21.5
niri>    Compiling syn v1.0.109
niri>    Compiling siphasher v1.0.2
niri>    Compiling io-lifetimes v1.0.11
niri>    Compiling xkeysym v0.2.1
niri>    Compiling strsim v0.11.1
niri>    Compiling static_assertions v1.1.0
niri>    Compiling clap_lex v1.1.0
niri>    Compiling regex v1.12.3
niri>    Compiling phf_shared v0.13.1
niri>    Compiling clap_builder v4.6.0
niri>    Compiling pango-sys v0.21.5
niri>    Compiling cairo-sys-rs v0.21.5
niri>    Compiling memmap2 v0.9.10
niri>    Compiling aho-corasick v1.1.4
niri>    Compiling libseat-sys v0.2.0
niri>    Compiling x11-dl v2.21.0
niri>    Compiling nix v0.31.2
niri>    Compiling proc-macro-error v1.0.4
niri>    Compiling futures-channel v0.3.32
niri>    Compiling paste v1.0.15
niri>    Compiling cursor-icon v1.2.0
niri>    Compiling xcursor v0.3.10
niri>    Compiling pixman-sys v0.1.0
niri>    Compiling getrandom v0.4.2
niri>    Compiling semver v1.0.28
niri>    Compiling xml-rs v0.8.28
niri>    Compiling smithay-client-toolkit v0.19.2
niri>    Compiling zmij v1.0.21
niri>    Compiling gbm-sys v0.4.0
niri>    Compiling input-sys v1.19.0
niri>    Compiling phf_generator v0.13.1
niri>    Compiling block-buffer v0.10.4
niri>    Compiling libdisplay-info-sys v0.3.0
niri>    Compiling crypto-common v0.1.7
niri>    Compiling rand_core v0.9.5
niri>    Compiling tracy-client-sys v0.28.0
niri>    Compiling winit v0.30.13
niri>    Compiling nix v0.30.1
niri>    Compiling unicode-linebreak v0.1.5
niri>    Compiling unicode-segmentation v1.13.2
niri>    Compiling x11rb-protocol v0.13.2
niri>    Compiling crc32fast v1.5.0
niri>    Compiling as-raw-xcb-connection v1.0.1
niri>    Compiling gl_generator v0.14.0
niri>    Compiling cgmath v0.18.0
niri>    Compiling unicode-width v0.1.14
niri>    Compiling simd-adler32 v0.3.9
niri>    Compiling is_ci v1.2.0
niri>    Compiling allocator-api2 v0.2.21
niri>    Compiling smawk v0.3.2
niri>    Compiling libseat v0.2.4
niri>    Compiling serde_json v1.0.149
niri>    Compiling foldhash v0.1.5
niri>    Compiling textwrap v0.15.2
niri>    Compiling supports-color v2.1.0
niri> error: failed to run custom build command for `libdisplay-info-sys v0.3.0`
niri> Caused by:
niri>   process didn't exit successfully: `/build/source/target/release/build/libdisplay-info-sys-8a21b2641469e586/build-script-build` (exit status: 101)
niri>   --- stdout
niri>   cargo:rerun-if-changed=/build/niri-26.04-vendor/source-registry-0/libdisplay-info-sys-0.3.0/Cargo.toml
niri>   cargo:rerun-if-env-changed=LIBDISPLAY_INFO_NO_PKG_CONFIG
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
niri>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG
niri>   cargo:rerun-if-env-changed=PKG_CONFIG
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
niri>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_PATH
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
niri>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
niri>   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
niri>   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
niri>   --- stderr
niri>   thread 'main' (5477) panicked at /build/niri-26.04-vendor/source-registry-0/libdisplay-info-sys-0.3.0/build.rs:9:51:
niri>   called `Result::unwrap()` on an `Err` value: PkgConfig(
niri>   pkg-config exited with status code 1
niri>   > PKG_CONFIG_PATH=/nix/store/b7x6chcrkkw0yx5ccrgl0lhzvxpfz9b2-libdisplay-info-0.4.0/lib/pkgconfig:/nix/store/gmjap7779bi62jq6gfnbc6qmhg3kzvps-libglvnd-1.7.0-dev/lib/pkgconfig:/nix/store/mpi0xx3npi99i72n80q43bmx7ypn85rp-libinput-1.31.3-dev/lib/pkgconfig:/nix/store/0w4b04fz6hghav0gcmvvq9gizlgp3jzy-systemd-minimal-libs-261-dev/lib/pkgconfig:/nix/store/0w4b04fz6hghav0gcmvvq9gizlgp3jzy-systemd-minimal-libs-261-dev/share/pkgconfig:/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/lib/pkgconfig:/nix/store/kzym5fa5jsw2ykpxlmdy9sswh5g81kxj-mesa-libgbm-26.1.3/lib/pkgconfig:/nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/lib/pkgconfig:/nix/store/i54snrx1bkzvzyil5ybzpgp6brviqbvd-pango-1.57.1-dev/lib/pkgconfig:/nix/store/3h6xnv0614bd6q4x57sjlrxy0hhshkkg-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/lp5dqcflpn6wnwnxcrv39yjsn45pwpys-fontconfig-2.18.1-dev/lib/pkgconfig:/nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/lib/pkgconfig:/nix/store/ydgdz8pf2in3rlb5agwkgr76vfrdf2s5-zlib-1.3.2-dev/share/pkgconfig:/nix/store/g9233lb7899rdmaw3gr6jnc35g8jxhmi-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/xkjdypjdb61dqq0z79fdqd1mjhw3k3vi-brotli-1.2.0-dev/lib/pkgconfig:/nix/store/c1zcwag5x9i24jj9nxv3dfn35ng33yn3-libpng-apng-1.6.58-dev/lib/pkgconfig:/nix/store/g0nnb14m078jyiwlhfmvj2jckz0cgmgx-expat-2.8.2-dev/lib/pkgconfig:/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib/pkgconfig:/nix/store/jhmp55f7pj4p0hw24d6c7zygsvgsv56a-libxext-1.3.7-dev/lib/pkgconfig:/nix/store/cnf77zjffsdyncsm7q2kgcsfi21hvbd8-xorgproto-2025.1/share/pkgconfig:/nix/store/fws1421cr8h1y4gb2wf66mr1c84005iv-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/b6wld0pjv5mqkdmp0xmjd5k830alq4w2-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/f7kgxfrak6yngbzj7gkzx7v7mq59fcml-libx11-1.8.13-dev/lib/pkgconfig:/nix/store/7w2z7kbvifnwg57divcmygmysqwa59s2-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/593rzz2xs5i67biyv2hz898j6v5ylms0-glib-2.88.1-dev/lib/pkgconfig:/nix/store/6hyghr8bpj6h9bavs8fp7v5w3qlc42i6-libffi-3.7.0-dev/lib/pkgconfig:/nix/store/ydrx7d5vkrzsa4jcjxihskxi1ydpwh3l-harfbuzz-13.2.1-dev/lib/pkgconfig:/nix/store/cq57xrw40gsph6x04y4y7jjbbns47hw4-graphite2-1.3.15-dev/lib/pkgconfig:/nix/store/z6b3vkjx6q5dr7yymalsxsld2z80vg2b-libxft-2.3.9-dev/lib/pkgconfig:/nix/store/4mn2svifmd94lq7vrrq3733dl84r5aqc-seatd-0.9.3-dev/lib/pkgconfig:/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/lib/pkgconfig:/nix/store/1wm786v5ia3iprwv7bs04sbisd2gakhg-dbus-1.16.2-dev/lib/pkgconfig:/nix/store/r01xiqzmkq9z43iw4dhq7z7jwsq5qpfk-pipewire-1.6.8-dev/lib/pkgconfig:/nix/store/yyn2602fggin0dqgvicd4rhlj9391bl0-systemd-261-dev/lib/pkgconfig:/nix/store/yyn2602fggin0dqgvicd4rhlj9391bl0-systemd-261-dev/share/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libdisplay-info 'libdisplay-info >= 0.1.0' 'libdisplay-info < 0.4.0'
niri>   pkg-config output:
niri>     Requested 'libdisplay-info < 0.4.0' but version of libdisplay-info is 0.4.0
niri>     You may find new versions of libdisplay-info at https://gitlab.freedesktop.org/emersion/libdisplay-info
niri>   The system library `libdisplay-info` required by crate `libdisplay-info-sys` was not found.
niri>   The file `libdisplay-info.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
niri>   PKG_CONFIG_PATH contains the following:
niri>       - /nix/store/b7x6chcrkkw0yx5ccrgl0lhzvxpfz9b2-libdisplay-info-0.4.0/lib/pkgconfig
niri>       - /nix/store/gmjap7779bi62jq6gfnbc6qmhg3kzvps-libglvnd-1.7.0-dev/lib/pkgconfig
niri>       - /nix/store/mpi0xx3npi99i72n80q43bmx7ypn85rp-libinput-1.31.3-dev/lib/pkgconfig
niri>       - /nix/store/0w4b04fz6hghav0gcmvvq9gizlgp3jzy-systemd-minimal-libs-261-dev/lib/pkgconfig
niri>       - /nix/store/0w4b04fz6hghav0gcmvvq9gizlgp3jzy-systemd-minimal-libs-261-dev/share/pkgconfig
niri>       - /nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/lib/pkgconfig
niri>       - /nix/store/kzym5fa5jsw2ykpxlmdy9sswh5g81kxj-mesa-libgbm-26.1.3/lib/pkgconfig
niri>       - /nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/lib/pkgconfig
niri>       - /nix/store/i54snrx1bkzvzyil5ybzpgp6brviqbvd-pango-1.57.1-dev/lib/pkgconfig
niri>       - /nix/store/3h6xnv0614bd6q4x57sjlrxy0hhshkkg-cairo-1.18.4-dev/lib/pkgconfig
niri>       - /nix/store/lp5dqcflpn6wnwnxcrv39yjsn45pwpys-fontconfig-2.18.1-dev/lib/pkgconfig
niri>       - /nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/lib/pkgconfig
niri>       - /nix/store/ydgdz8pf2in3rlb5agwkgr76vfrdf2s5-zlib-1.3.2-dev/share/pkgconfig
niri>       - /nix/store/g9233lb7899rdmaw3gr6jnc35g8jxhmi-bzip2-1.0.8-dev/lib/pkgconfig
niri>       - /nix/store/xkjdypjdb61dqq0z79fdqd1mjhw3k3vi-brotli-1.2.0-dev/lib/pkgconfig
niri>       - /nix/store/c1zcwag5x9i24jj9nxv3dfn35ng33yn3-libpng-apng-1.6.58-dev/lib/pkgconfig
niri>       - /nix/store/g0nnb14m078jyiwlhfmvj2jckz0cgmgx-expat-2.8.2-dev/lib/pkgconfig
niri>       - /nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib/pkgconfig
niri>       - /nix/store/jhmp55f7pj4p0hw24d6c7zygsvgsv56a-libxext-1.3.7-dev/lib/pkgconfig
niri>       - /nix/store/cnf77zjffsdyncsm7q2kgcsfi21hvbd8-xorgproto-2025.1/share/pkgconfig
niri>       - /nix/store/fws1421cr8h1y4gb2wf66mr1c84005iv-libxau-1.0.12-dev/lib/pkgconfig
niri>       - /nix/store/b6wld0pjv5mqkdmp0xmjd5k830alq4w2-libxrender-0.9.12-dev/lib/pkgconfig
niri>       - /nix/store/f7kgxfrak6yngbzj7gkzx7v7mq59fcml-libx11-1.8.13-dev/lib/pkgconfig
niri>       - /nix/store/7w2z7kbvifnwg57divcmygmysqwa59s2-libxcb-1.17.0-dev/lib/pkgconfig
niri>       - /nix/store/593rzz2xs5i67biyv2hz898j6v5ylms0-glib-2.88.1-dev/lib/pkgconfig
niri>       - /nix/store/6hyghr8bpj6h9bavs8fp7v5w3qlc42i6-libffi-3.7.0-dev/lib/pkgconfig
niri>       - /nix/store/ydrx7d5vkrzsa4jcjxihskxi1ydpwh3l-harfbuzz-13.2.1-dev/lib/pkgconfig
niri>       - /nix/store/cq57xrw40gsph6x04y4y7jjbbns47hw4-graphite2-1.3.15-dev/lib/pkgconfig
niri>       - /nix/store/z6b3vkjx6q5dr7yymalsxsld2z80vg2b-libxft-2.3.9-dev/lib/pkgconfig
niri>       - /nix/store/4mn2svifmd94lq7vrrq3733dl84r5aqc-seatd-0.9.3-dev/lib/pkgconfig
niri>       - /nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/lib/pkgconfig
niri>       - /nix/store/1wm786v5ia3iprwv7bs04sbisd2gakhg-dbus-1.16.2-dev/lib/pkgconfig
niri>       - /nix/store/r01xiqzmkq9z43iw4dhq7z7jwsq5qpfk-pipewire-1.6.8-dev/lib/pkgconfig
niri>       - /nix/store/yyn2602fggin0dqgvicd4rhlj9391bl0-systemd-261-dev/lib/pkgconfig
niri>       - /nix/store/yyn2602fggin0dqgvicd4rhlj9391bl0-systemd-261-dev/share/pkgconfig
niri>   HINT: you may need to install a package such as libdisplay-info, libdisplay-info-dev or libdisplay-info-devel.
niri>   )
niri>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
niri> warning: build failed, waiting for other jobs to finish...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260719.ea052fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/starryreverie/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/starryreverie/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/starryreverie/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/starryreverie/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ng3bhk9dmx74y7bh7mpdwsn9v7505761-lix-2.95.2/share`
 - nixpkgs: `github:NixOS/nixpkgs/e013e5eff0ac901bac2e9c85d860bcc3ae53fd31`

### Notify maintainers

@sodiboo @getchoo @zimward

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545976
