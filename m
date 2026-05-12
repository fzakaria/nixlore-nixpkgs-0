From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.helix
Date: Tue, 12 May 2026 03:48:44 +0000
Message-ID: <519240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519240
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build "<nixpkgs>" --argstr localSystem x86_64-linux --argstr crossSystem aarch64-linux -A helix`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lma955vdcdvj3qjxcpn5yla9nym569hz-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/pilhhaipis3335x1dj9fwd9y1jfk4szb-mdbook-0.5-support.patch
patching file helix-term/src/commands.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/helix-unwrapped-25.07.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 32 --target aarch64-unknown-linux-gnu --offline --profile release
SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
CARGO_PROFILE_RELEASE_STRIP=false
doc=/nix/store/lzx99fh64l0i5j0yhnwr5xagka3ffvqd-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1-doc
NIX_BUILD_CORES=32
configureFlags=--bindir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/bin --sbindir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/sbin --includedir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/include --mandir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/share/man --infodir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/share/info --docdir=/nix/store/lzx99fh64l0i5j0yhnwr5xagka3ffvqd-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1-doc/share/doc/helix-unwrapped-aarch64-unknown-linux-gnu --libdir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/lib --libexecdir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/libexec --localedir=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/share/locale --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
PKG_CONFIG_ALLOW_CROSS=1
cargoBuildType=release
mesonFlags=--cross-file=/nix/store/hr9vv8yrnnbbfbam46hw71zdjv7swr45-cross-file.conf
shell=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
depsHostHost=
cargoCheckNoDefaultFeatures=
STRINGS=aarch64-unknown-linux-gnu-strings
NIX_MAIN_PROGRAM=hx
src=/nix/store/lma955vdcdvj3qjxcpn5yla9nym569hz-source
depsTargetTarget=
cargoDeps=/nix/store/36f4n7s952jf4425n91rcp3hpmdwj5wz-helix-unwrapped-25.07.1-vendor
stdenv=/nix/store/aw66v4gr5jhwzxfl79128xk6qb5kr9iy-stdenv-linux
builder=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
NIX_CC_WRAPPER_TARGET_HOST_aarch64_unknown_linux_gnu=1
PWD=/build/source
SOURCE_DATE_EPOCH=315532800
pname=helix-unwrapped
NIX_ENFORCE_NO_NATIVE=1
cargoCheckFeatures=
CXX=aarch64-unknown-linux-gnu-g++
TEMPDIR=/build
system=x86_64-linux
TZ=UTC
cargoCheckType=release
doInstallCheck=
HOME=/homeless-shelter
NIX_BINTOOLS=/nix/store/mvkgmwyr79ckc6dv2077ysxmgribabxz-aarch64-unknown-linux-gnu-binutils-wrapper-2.46
GZIP_NO_TIMESTAMPS=1
depsTargetTargetPropagated=
cmakeFlags=-DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=aarch64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
NIX_SSL_CERT_FILE=/no-cert-file.crt
version=25.07.1
outputs=out doc
NIX_STORE=/nix/store
TMPDIR=/build
HELIX_DEFAULT_RUNTIME=/nix/store/qvj4y39p5gxbzjdy888k5xhwna36h857-helix-default-runtime
LD=aarch64-unknown-linux-gnu-ld
NIX_ENFORCE_PURITY=1
READELF=aarch64-unknown-linux-gnu-readelf
doCheck=
NIX_LOG_FD=2
depsBuildBuild=
versionCheckProgram=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/bin/hx
TERM=xterm-256color
SIZE=aarch64-unknown-linux-gnu-size
propagatedNativeBuildInputs=
strictDeps=1
AR=aarch64-unknown-linux-gnu-ar
AS=aarch64-unknown-linux-gnu-as
configurePhase=runHook preConfigure
runHook postConfigure

TEMP=/build
SHLVL=1
NIX_BUILD_TOP=/build
NM=aarch64-unknown-linux-gnu-nm
NIX_CFLAGS_COMPILE= -frandom-seed=gzg48wdlbs
patches=/nix/store/pilhhaipis3335x1dj9fwd9y1jfk4szb-mdbook-0.5-support.patch
postInstall=installShellCompletion contrib/completion/hx.{bash,fish,zsh}
mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
cp contrib/Helix.desktop $out/share/applications/Helix.desktop
cp contrib/helix.png $out/share/icons/hicolor/256x256/apps/helix.png
mkdir -p $doc/share/doc
cp -r ../book-html $doc/share/doc/$name

cargoBuildFeatures=
cargoHash=sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=
buildInputs=
SSL_CERT_FILE=/no-cert-file.crt
depsBuildTarget=
OBJCOPY=aarch64-unknown-linux-gnu-objcopy
out=/nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1
STRIP=aarch64-unknown-linux-gnu-strip
HELIX_DISABLE_AUTO_GRAMMAR_BUILD=1
postPatch=# mdbook 0.5 uses asset hashing for CSS/JS files
# Remove custom theme to use default mdbook theme with correct asset references
rm -f book/theme/index.hbs

XDG_DATA_DIRS=/nix/store/aqglvhf1925hr0mgmlbs4pgc9l8vcyl7-mdbook-0.5.2/share:/nix/store/0rwz0a35qxbvkqq3rzbnq4p70frcpr0i-aarch64-unknown-linux-gnu-cargo-1.94.1/share:/nix/store/66lksljlljdd5ppgvfk8g89y8xgqcxd7-patchelf-0.15.2/share
TMP=/build
OBJDUMP=aarch64-unknown-linux-gnu-objdump
PATH=/nix/store/aqglvhf1925hr0mgmlbs4pgc9l8vcyl7-mdbook-0.5.2/bin:/nix/store/ssxlfnba17azvwkip6qzsprsjf2x3fs9-auditable-aarch64-unknown-linux-gnu-cargo-1.94.1/bin:/nix/store/23j0mivncpm33ndr43j84v6iqj0g1ycx-aarch64-unknown-linux-gnu-rustc-wrapper-1.94.1/bin:/nix/store/0rwz0a35qxbvkqq3rzbnq4p70frcpr0i-aarch64-unknown-linux-gnu-cargo-1.94.1/bin:/nix/store/66lksljlljdd5ppgvfk8g89y8xgqcxd7-patchelf-0.15.2/bin:/nix/store/1pnlqc5q7607hzbnlh08p1k6nlrymbp1-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin:/nix/store/d1c2lcnc7kgjn71xrbxhw8m5dx9cgbib-aarch64-unknown-linux-gnu-gcc-15.2.0/bin:/nix/store/7gzw19y3ajxg5yliy2c1n1i2azizdf57-glibc-aarch64-unknown-linux-gnu-2.42-61-bin/bin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin:/nix/store/mvkgmwyr79ckc6dv2077ysxmgribabxz-aarch64-unknown-linux-gnu-binutils-wrapper-2.46/bin:/nix/store/0i0c87hn5awzz9k69jgvs2is756d7b77-aarch64-unknown-linux-gnu-binutils-2.46/bin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/bin:/nix/store/hx084k7pgz4n0vgkvil9gbcnl8y6p1xf-diffutils-3.12/bin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/bin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/bin:/nix/store/lakv43kv98sl6h0ba6wnyg513mcq61vl-gawk-5.4.0/bin:/nix/store/rnvb7bvp53v2dw7pcwh9xb89x5z4rjib-gnutar-1.35/bin:/nix/store/9lhr1c3l9qzv8pzp3idmii1nwvxxjys3-gzip-1.14/bin:/nix/store/zj6r42syyswkhrr174bzppj3n7xhq936-bzip2-1.0.8-bin/bin:/nix/store/yvrwcs1a45rj8142n0l2w9q9s6akamjr-gnumake-4.4.1/bin:/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin:/nix/store/zj7mxwji29zvj9vl70iip7gw4h6ljfam-patch-2.8/bin:/nix/store/2nm5c858fh52s6mhcffm07s3biaxys44-xz-5.8.3-bin/bin:/nix/store/iscmg3ivhx7z67dz14lrg7p77gnsa4dw-file-5.45/bin
propagatedBuildInputs=
CC=aarch64-unknown-linux-gnu-gcc
NIX_CC=/nix/store/1pnlqc5q7607hzbnlh08p1k6nlrymbp1-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0
NIX_BINTOOLS_WRAPPER_TARGET_HOST_aarch64_unknown_linux_gnu=1
depsBuildTargetPropagated=
depsBuildBuildPropagated=
RUST_LOG=
postBuild=mdbook build book -d ../book-html

CONFIG_SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
__structuredAttrs=
RANLIB=aarch64-unknown-linux-gnu-ranlib
NIX_HARDENING_ENABLE=bindnow format fortify fortify3 libcxxhardeningfast pic relro stackclashprotection stackprotector strictflexarrays1 strictoverflow zerocallusedregs
cargoBuildNoDefaultFeatures=
OLDPWD=/build
NIX_LDFLAGS=-rpath /nix/store/gzg48wdlbsj4pm9kpgsqfilx3wc14q35-helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1/lib 
nativeBuildInputs=/nix/store/m1gsfdqfgbvx2kwqdpg32nms1kvp27br-install-shell-files /nix/store/aqglvhf1925hr0mgmlbs4pgc9l8vcyl7-mdbook-0.5.2 /nix/store/ssxlfnba17azvwkip6qzsprsjf2x3fs9-auditable-aarch64-unknown-linux-gnu-cargo-1.94.1 /nix/store/63lf9f51dipfkvaj5rfzaxd80izy8y3r-cargo-build-hook.sh /nix/store/5xyyja039vi6hwwfd1jahzs2zml8l7n2-cargo-check-hook.sh /nix/store/lp4bly1q4n7mqd253r7yhpxpjcxdadpk-cargo-install-hook.sh /nix/store/l8067dn067s0xggz3han48cg0lmb5nw6-cargo-setup-hook.sh /nix/store/23j0mivncpm33ndr43j84v6iqj0g1ycx-aarch64-unknown-linux-gnu-rustc-wrapper-1.94.1 /nix/store/0rwz0a35qxbvkqq3rzbnq4p70frcpr0i-aarch64-unknown-linux-gnu-cargo-1.94.1
name=helix-unwrapped-aarch64-unknown-linux-gnu-25.07.1
depsHostHostPropagated=
_=/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/env
CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc
CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/c++
CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc
CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu
HOST_CC=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc
HOST_CXX=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/c++
CC_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/1pnlqc5q7607hzbnlh08p1k6nlrymbp1-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin/aarch64-unknown-linux-gnu-cc
CXX_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/1pnlqc5q7607hzbnlh08p1k6nlrymbp1-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin/aarch64-unknown-linux-gnu-c++
CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/1pnlqc5q7607hzbnlh08p1k6nlrymbp1-aarch64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin/aarch64-unknown-linux-gnu-cc
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.12
   Compiling libc v0.2.174
   Compiling memchr v2.7.4
   Compiling autocfg v1.3.0
   Compiling cfg-if v1.0.0
   Compiling thiserror v2.0.12
   Compiling smallvec v1.15.1
   Compiling regex-syntax v0.8.5
   Compiling log v0.4.27
   Compiling version_check v0.9.5
   Compiling serde v1.0.219
   Compiling once_cell v1.21.3
   Compiling parking_lot_core v0.9.11
   Compiling scopeguard v1.2.0
   Compiling stable_deref_trait v1.2.0
   Compiling home v0.5.9
   Compiling fastrand v2.1.1
   Compiling tinyvec_macros v0.1.1
   Compiling gix-trace v0.1.12
   Compiling allocator-api2 v0.2.18
   Compiling bitflags v2.9.1
   Compiling zlib-rs v0.5.0
   Compiling same-file v1.0.6
   Compiling rustix v1.0.7
   Compiling typenum v1.18.0
   Compiling heapless v0.8.0
   Compiling byteorder v1.5.0
   Compiling getrandom v0.3.1
   Compiling zerocopy v0.8.25
   Compiling crossbeam-utils v0.8.20
   Compiling itoa v1.0.11
   Compiling crc32fast v1.4.2
   Compiling tinyvec v1.8.0
   Compiling linux-raw-sys v0.9.2
   Compiling jiff v0.2.10
   Compiling writeable v0.5.5
   Compiling litemap v0.7.3
   Compiling static_assertions v1.1.0
   Compiling walkdir v2.5.0
   Compiling foldhash v0.1.5
   Compiling icu_locid_transform_data v1.5.0
   Compiling shlex v1.3.0
   Compiling hash32 v0.3.1
   Compiling equivalent v1.0.1
   Compiling kstring v2.0.2
   Compiling generic-array v0.14.7
   Compiling ahash v0.8.12
   Compiling lock_api v0.4.13
   Compiling slab v0.4.9
   Compiling icu_properties_data v1.5.0
   Compiling utf16_iter v1.0.5
   Compiling cc v1.2.29
   Compiling utf8_iter v1.0.4
   Compiling icu_normalizer_data v1.5.0
   Compiling write16 v1.0.0
   Compiling anyhow v1.0.98
   Compiling unicode-bom v2.0.3
   Compiling percent-encoding v2.3.1
   Compiling encoding_rs v0.8.35
   Compiling helix-loader v25.7.1 (/build/source/helix-loader)
   Compiling str_indices v0.4.3
   Compiling pin-project-lite v0.2.14
   Compiling futures-core v0.3.31
   Compiling hashbrown v0.15.4
   Compiling form_urlencoded v1.2.1
   Compiling arc-swap v1.7.1
   Compiling shell-words v1.1.0
   Compiling unicode-segmentation v1.12.0
   Compiling aho-corasick v1.1.3
   Compiling winnow v0.7.10
   Compiling rayon-core v1.12.1
   Compiling num-traits v0.2.19
   Compiling ropey v1.6.1
   Compiling libloading v0.8.7
   Compiling serde_json v1.0.140
   Compiling bytes v1.7.1
   Compiling fnv v1.0.7
   Compiling toml_write v0.1.2
   Compiling env_home v0.1.0
   Compiling smartstring v1.0.1
   Compiling slotmap v1.0.7
   Compiling etcetera v0.10.0
   Compiling futures-task v0.3.31
   Compiling pin-utils v0.1.0
   Compiling quote v1.0.40
   Compiling crossbeam-epoch v0.9.18
   Compiling unicode-general-category v1.0.0
   Compiling ryu v1.0.18
   Compiling unicode-normalization v0.1.23
   Compiling dunce v1.0.5
   Compiling either v1.13.0
   Compiling futures-util v0.3.31
   Compiling syn v2.0.101
   Compiling cpufeatures v0.2.17
   Compiling memmap2 v0.9.4
   Compiling signal-hook-registry v1.4.2
   Compiling gix-sec v0.11.0
   Compiling mio v1.0.2
   Compiling indexmap v2.10.0
   Compiling crossbeam-deque v0.8.5
   Compiling filetime v0.2.25
   Compiling socket2 v0.5.7
   Compiling num_cpus v1.16.0
   Compiling parking_lot v0.12.4
   Compiling nucleo-matcher v0.3.1
   Compiling threadpool v1.8.1
   Compiling prodash v29.0.2
   Compiling smawk v0.3.2
   Compiling unicode-linebreak v0.1.5
   Compiling iana-time-zone v0.1.60
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling tree-house-bindings v0.2.1
   Compiling signal-hook v0.3.18
   Compiling rayon v1.10.0
   Compiling unicode-width v0.2.0
   Compiling digest v0.10.7
   Compiling chrono v0.4.41
   Compiling imara-diff v0.2.0
   Compiling imara-diff v0.1.8
   Compiling sha1 v0.10.6
   Compiling textwrap v0.16.2
   Compiling helix-parsec v25.7.1 (/build/source/helix-parsec)
   Compiling clru v0.6.2
   Compiling unicode-width v0.1.12
   Compiling sha1-checked v0.10.0
   Compiling regex-automata v0.4.9
   Compiling tempfile v3.20.0
   Compiling which v8.0.0
warning: tree-house-bindings@0.2.1: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
error: failed to run custom build command for `tree-house-bindings v0.2.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/tree-house-bindings-a00d429086eccf90/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/lexer.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/node.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/subtree.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/alloc.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/stack.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/wasm_store.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/query.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/parser.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/language.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/tree_cursor.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/error_costs.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/clock.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/ts_assert.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/unicode.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/tree.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/get_changed_ranges.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/reusable_node.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/length.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/unicode
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/array.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/reduce_action.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/wasm
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/language.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/tree_cursor.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/wasm_store.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/parser.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/host.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/alloc.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/stack.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/lexer.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/subtree.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/atomic.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/point.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/portable
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/tree.c
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/get_changed_ranges.h
  cargo:rerun-if-changed=/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/lib.c
  OUT_DIR = Some(/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out)
  OPT_LEVEL = Some(0)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = None
  cargo:rerun-if-env-changed=CC
  CC = Some(aarch64-unknown-linux-gnu-gcc)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  OUT_DIR = Some(/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  OUT_DIR = Some(/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  OUT_DIR = Some(/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  OUT_DIR = Some(/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  OUT_DIR = Some(/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'

  --- stderr


  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): LC_ALL="C" "aarch64-unknown-linux-gnu-gcc" "-O0" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src" "-I" "/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/include" "-D_POSIX_C_SOURCE=200112L" "-D_DEFAULT_SOURCE" "-o" "/build/source/target/release/build/tree-house-bindings-5a34b4f0d85ac1c0/out/b806f2a2e4fa92ed-lib.o" "-c" "/build/helix-unwrapped-25.07.1-vendor/source-registry-0/tree-house-bindings-0.2.1/vendor/src/lib.c"


warning: build failed, waiting for other jobs to finish...
```
### Additional context

This is probably more of a bug with the `tree-house-bindings` crate than anything, but I am unsure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/will/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/will/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/will/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/will/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/will/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/5fkl1zj2m7myca74lqnanvj1mblj2776-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w4h7bmb9w6igc7zh13qbdj7gs4didlb7-lix-2.94.2/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

/cc @aciceri @danth @90-008

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519240
