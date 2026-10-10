From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: remove obsolete x86_64-darwin code
Date: Sat, 10 Oct 2026 00:09:39 +0000
Message-ID: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
In-Reply-To: <572291@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291/commits/dabcce9f72286d44fdf521018efa3c24ffbd659a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.11 no longer supports x86_64-darwin. Hence:

- simplify: darwin && aarch64 -> darwin
- remove: darwin && x86_64

Assisted-by: Codex, GPT-6.1-Sol medium
---
 nixos/modules/services/misc/tabby.nix         |  2 +-
 pkgs/by-name/_7/_7kaa/package.nix             |  2 +-
 pkgs/by-name/_9/_9base/package.nix            |  2 +-
 pkgs/by-name/ac/acpica-tools/package.nix      |  4 +-
 pkgs/by-name/ar/arrow-cpp/package.nix         |  6 ---
 pkgs/by-name/as/asl/package.nix               |  2 +-
 pkgs/by-name/av/avalonia-ilspy/package.nix    |  2 +-
 pkgs/by-name/ba/batmon/package.nix            |  2 +-
 pkgs/by-name/ba/bazel_7/package.nix           |  9 +---
 pkgs/by-name/ba/bazel_8/package.nix           |  5 +-
 pkgs/by-name/ba/bazel_9/package.nix           |  5 +-
 pkgs/by-name/bi/bic/package.nix               |  2 +-
 pkgs/by-name/bi/bicep-lsp/package.nix         |  2 +-
 pkgs/by-name/bi/bitcoin-knots/package.nix     |  2 +-
 pkgs/by-name/bi/bitcoin/package.nix           |  2 +-
 pkgs/by-name/bo/boehmgc/package.nix           |  9 +---
 pkgs/by-name/bu/buildkite-cli/package.nix     |  6 ---
 pkgs/by-name/ca/cabinpkg/package.nix          |  1 -
 pkgs/by-name/ca/cakelisp/package.nix          |  2 +-
 pkgs/by-name/ca/cargo-watch/package.nix       |  7 ---
 pkgs/by-name/ca/catalyst/package.nix          | 11 ++---
 pkgs/by-name/ca/catboost/package.nix          |  7 +--
 pkgs/by-name/cd/cdrtools/package.nix          |  2 +-
 pkgs/by-name/ce/certdump/package.nix          |  2 +-
 pkgs/by-name/ch/chez/package.nix              |  2 +-
 pkgs/by-name/ci/circt/package.nix             | 17 +------
 pkgs/by-name/cl/clightning/package.nix        |  7 ---
 pkgs/by-name/de/dejagnu/package.nix           |  2 +-
 pkgs/by-name/di/diffutils/package.nix         |  6 +--
 pkgs/by-name/dl/dlib/package.nix              |  2 +-
 pkgs/by-name/dm/dmd/generic.nix               |  3 --
 pkgs/by-name/do/dockutil/package.nix          |  4 +-
 pkgs/by-name/ec/echidna/package.nix           |  2 +-
 pkgs/by-name/ed/edk2-uefi-shell/package.nix   |  2 +-
 pkgs/by-name/el/elements/package.nix          |  4 +-
 pkgs/by-name/fl/flopoco/package.nix           |  4 --
 .../by-name/fm/fmi-reference-fmus/package.nix |  2 +-
 pkgs/by-name/fv/fverb/package.nix             |  2 +-
 pkgs/by-name/fx/fx/package.nix                |  5 --
 .../gc/gcc-arm-embedded-13/package.nix        | 49 ++++++-------------
 pkgs/by-name/gd/gdal/package.nix              |  3 +-
 pkgs/by-name/gd/gdb/package.nix               |  6 +--
 pkgs/by-name/ge/gemini-cli-bin/package.nix    |  4 --
 pkgs/by-name/ge/geos/package.nix              |  5 --
 pkgs/by-name/gf/gforth/package.nix            |  3 --
 pkgs/by-name/gh/ghostie/package.nix           |  1 -
 pkgs/by-name/gi/git-spice/package.nix         |  6 ---
 pkgs/by-name/gi/git/package.nix               |  2 +-
 .../github-copilot-intellij-agent/package.nix |  5 +-
 pkgs/by-name/gi/github-runner/package.nix     |  2 +-
 pkgs/by-name/gi/gitit/package.nix             |  2 +-
 pkgs/by-name/gl/gleam/package.nix             | 21 --------
 pkgs/by-name/gn/gnugrep/package.nix           |  3 --
 pkgs/by-name/go/go-mockery/package.nix        |  7 ---
 pkgs/by-name/gr/groestlcoin/package.nix       |  2 +-
 pkgs/by-name/gt/gtk4/package.nix              |  3 --
 pkgs/by-name/gu/gurk-rs/package.nix           |  4 --
 pkgs/by-name/gw/gwyddion/package.nix          |  2 +-
 pkgs/by-name/gz/gz-math/package.nix           |  2 +-
 pkgs/by-name/hc/hci/package.nix               |  8 +--
 pkgs/by-name/he/hercules-ci-agent/package.nix |  2 +-
 pkgs/by-name/il/ilspycmd/package.nix          |  2 +-
 pkgs/by-name/in/inform7/package.nix           |  3 +-
 pkgs/by-name/in/inngest/package.nix           |  2 +-
 pkgs/by-name/io/iozone/package.nix            |  2 -
 pkgs/by-name/is/isabelle/package.nix          |  4 --
 pkgs/by-name/ja/jameica/package.nix           |  2 -
 pkgs/by-name/je/jemalloc/package.nix          |  5 +-
 pkgs/by-name/ju/julec/package.nix             |  2 -
 pkgs/by-name/k9/k9s/package.nix               |  2 +-
 pkgs/by-name/kv/kvrocks/package.nix           |  2 +-
 pkgs/by-name/la/lapack-reference/package.nix  |  2 +-
 pkgs/by-name/la/lapack/package.nix            |  4 --
 pkgs/by-name/lc/lcdproc/package.nix           |  2 +-
 pkgs/by-name/ld/ldc/bootstrap.nix             |  3 +-
 pkgs/by-name/li/libffi_3_3/package.nix        |  2 +-
 pkgs/by-name/li/libgcrypt/package.nix         |  4 +-
 pkgs/by-name/li/libglvnd/package.nix          |  2 +-
 pkgs/by-name/li/libjxl/package.nix            |  4 +-
 pkgs/by-name/li/libmspub/package.nix          |  2 +-
 pkgs/by-name/li/liboil/package.nix            |  6 ---
 pkgs/by-name/li/libplist/package.nix          |  2 +-
 pkgs/by-name/li/libredirect/package.nix       |  4 +-
 pkgs/by-name/li/lighthouse/package.nix        |  2 +-
 pkgs/by-name/li/link-grammar/package.nix      |  3 +-
 pkgs/by-name/lp/lp_solve/package.nix          |  5 +-
 pkgs/by-name/lu/lucky-commit/package.nix      |  2 +-
 pkgs/by-name/ma/matrix-conduit/package.nix    |  4 +-
 pkgs/by-name/mc/mc/package.nix                |  2 +-
 pkgs/by-name/mi/micropython/package.nix       |  4 +-
 pkgs/by-name/mi/mistral-rs/package.nix        |  5 +-
 pkgs/by-name/mk/mkp224o/package.nix           |  2 +-
 pkgs/by-name/mo/motion/package.nix            |  2 +-
 pkgs/by-name/ms/msedit/package.nix            |  7 ---
 pkgs/by-name/na/namecoind/package.nix         |  2 +-
 pkgs/by-name/nd/ndcurves/package.nix          |  3 --
 pkgs/by-name/ne/nest-cli/package.nix          |  2 +-
 pkgs/by-name/ni/nim-unwrapped/package.nix     |  2 +-
 pkgs/by-name/nl/nlojet/package.nix            |  4 +-
 pkgs/by-name/ns/ns-3/package.nix              |  3 +-
 pkgs/by-name/nt/ntpd-rs/package.nix           |  2 -
 pkgs/by-name/nu/nusmv/package.nix             | 24 +++------
 pkgs/by-name/oa/oama/package.nix              |  7 +--
 pkgs/by-name/op/openlist/package.nix          |  6 ---
 pkgs/by-name/op/openscreen/package.nix        |  4 --
 .../or/oracle-instantclient/package.nix       |  6 +--
 pkgs/by-name/or/orc/package.nix               |  5 --
 pkgs/by-name/pa/papilo/package.nix            | 23 ++++-----
 pkgs/by-name/pc/pc-ble-driver/package.nix     |  2 +-
 pkgs/by-name/pi/pixelflasher/package.nix      |  6 +--
 pkgs/by-name/pl/platformio-core/package.nix   |  2 +-
 pkgs/by-name/po/poetry/unwrapped.nix          |  4 +-
 pkgs/by-name/pr/presenterm/package.nix        | 18 ++-----
 pkgs/by-name/qr/qrupdate/package.nix          | 13 ++---
 pkgs/by-name/ra/rav1e/package.nix             |  8 ---
 .../re/reattach-to-user-namespace/package.nix |  4 +-
 pkgs/by-name/re/renameutils/package.nix       |  2 +-
 pkgs/by-name/rl/rlottie/package.nix           |  4 +-
 pkgs/by-name/ro/rotonda/package.nix           | 19 +++----
 pkgs/by-name/rs/rs-reticulum/package.nix      |  2 +-
 pkgs/by-name/sa/sacrifice/package.nix         |  2 +-
 .../by-name/sa/sagittarius-scheme/package.nix |  4 --
 pkgs/by-name/sd/sdl12-compat/package.nix      |  2 +-
 pkgs/by-name/sh/shaderc/package.nix           |  2 +-
 pkgs/by-name/si/sile/package.nix              |  2 +-
 pkgs/by-name/so/soupault/package.nix          |  2 +-
 .../st/stable-diffusion-cpp/package.nix       |  2 +-
 pkgs/by-name/st/starboard/package.nix         |  4 --
 pkgs/by-name/st/starship/package.nix          |  2 +-
 pkgs/by-name/st/stockfish/package.nix         |  6 +--
 pkgs/by-name/st/stoolap/package.nix           |  2 +-
 pkgs/by-name/sv/svix-server/package.nix       |  2 -
 pkgs/by-name/sw/swt/package.nix               |  2 -
 pkgs/by-name/ta/tab-rs/package.nix            |  2 +-
 pkgs/by-name/ta/tabby/package.nix             | 12 ++---
 pkgs/by-name/ta/tachyon/package.nix           |  2 -
 pkgs/by-name/td/tdlib/package.nix             |  2 +-
 .../te/telepathy-mission-control/package.nix  |  4 +-
 pkgs/by-name/te/temporal-cli/package.nix      |  3 +-
 pkgs/by-name/te/texture-synthesis/package.nix |  2 +-
 pkgs/by-name/ti/tinycc/package.nix            |  4 +-
 pkgs/by-name/ti/tinygo/package.nix            |  2 +-
 pkgs/by-name/to/tootik/package.nix            |  2 +-
 pkgs/by-name/ub/ubus/package.nix              |  6 ---
 pkgs/by-name/um/umurmur/package.nix           |  2 +-
 pkgs/by-name/un/unicorn/package.nix           |  2 +-
 .../universal-android-debloater/package.nix   |  1 -
 pkgs/by-name/uw/uwsgi/package.nix             |  2 +-
 pkgs/by-name/vl/vlc-bin/package.nix           | 19 +------
 pkgs/by-name/vo/volantes-cursors/package.nix  |  2 +-
 pkgs/by-name/wa/wasmer/package.nix            |  5 +-
 pkgs/by-name/wh/whisper-cpp/package.nix       |  2 +-
 pkgs/by-name/x1/x16/rom.nix                   |  2 +-
 pkgs/by-name/xe/xemu/package.nix              | 14 ++----
 pkgs/by-name/xp/xplr/package.nix              |  6 ---
 pkgs/by-name/ya/yaneuraou/package.nix         |  7 +--
 pkgs/by-name/zb/zbctl/package.nix             |  7 +--
 pkgs/by-name/zc/zcash/package.nix             |  2 +-
 .../compilers/chicken/4/chicken.nix           |  2 +-
 .../compilers/chicken/common/chicken.nix      |  2 +-
 pkgs/development/compilers/gcc/default.nix    |  4 +-
 .../compilers/ghc/common-hadrian.nix          |  2 +-
 .../ghc/common-make-native-bignum.nix         |  2 +-
 .../compilers/julia/generic-bin.nix           |  6 ---
 pkgs/development/compilers/mono/generic.nix   |  6 +--
 pkgs/development/compilers/ocaml/generic.nix  |  6 +--
 pkgs/development/compilers/rust/rustc.nix     |  9 ----
 pkgs/development/compilers/sbcl/default.nix   | 13 +----
 .../haskell-modules/configuration-common.nix  | 13 +----
 .../haskell-modules/configuration-darwin.nix  | 19 -------
 .../haskell-modules/configuration-nix.nix     |  2 +-
 .../interpreters/erlang/generic-builder.nix   |  4 +-
 .../development/libraries/libubox/default.nix |  6 ---
 pkgs/development/libraries/opencv/4.x.nix     | 15 +++---
 .../libraries/qt-5/modules/qt3d.nix           |  4 +-
 .../libraries/qt-5/modules/qtdatavis3d.nix    |  4 +-
 .../ocaml-modules/mirage-crypto/rng.nix       | 10 ----
 .../ocaml-modules/sail/default.nix            |  2 +-
 .../python-modules/accelerate/default.nix     |  4 --
 .../python-modules/ax-platform/default.nix    |  5 --
 .../python-modules/bambi/default.nix          |  2 +-
 .../boost-histogram/default.nix               |  2 +-
 .../python-modules/botorch/default.nix        |  2 +-
 .../development/python-modules/capstone/4.nix |  2 +-
 .../python-modules/capstone/default.nix       |  2 +-
 .../python-modules/captum/default.nix         |  2 +-
 .../python-modules/debugpy/default.nix        |  4 +-
 .../python-modules/devito/default.nix         |  7 +--
 .../python-modules/dmsuite/default.nix        |  2 +-
 .../python-modules/flask-session/default.nix  |  4 +-
 .../python-modules/gpytorch/default.nix       |  8 ---
 .../python-modules/httpx/default.nix          |  2 +-
 .../python-modules/jaxlib/default.nix         |  2 -
 .../python-modules/librosa/default.nix        |  2 +-
 .../python-modules/maestral/default.nix       |  3 +-
 .../python-modules/mmcv/default.nix           |  4 --
 .../python-modules/mpmath/default.nix         | 11 -----
 .../python-modules/mygpoclient/default.nix    |  5 --
 .../python-modules/narwhals/default.nix       |  6 ---
 .../python-modules/numpy/default.nix          |  4 --
 .../python-modules/pandas-stubs/default.nix   |  2 +-
 .../python-modules/pandas/default.nix         |  2 +-
 .../python-modules/picos/default.nix          |  2 +-
 .../python-modules/pip-tools/default.nix      |  2 +-
 .../piper-phonemize/default.nix               |  2 -
 .../python-modules/pomegranate/default.nix    |  8 ---
 .../python-modules/pycurl/default.nix         |  2 +-
 pkgs/development/python-modules/pyqt/5.x.nix  |  2 +-
 .../python-modules/pytest-forked/default.nix  |  2 -
 .../python-modules/rapidfuzz/default.nix      |  4 --
 .../python-modules/requests/default.nix       |  4 +-
 .../development/python-modules/rq/default.nix |  3 +-
 .../python-modules/scikit-image/default.nix   |  2 +-
 .../scikit-survival/default.nix               |  2 +-
 .../python-modules/scipy/default.nix          |  6 +--
 .../python-modules/shapely/default.nix        |  2 +-
 .../python-modules/sourmash/default.nix       |  2 +-
 .../python-modules/tinygrad/default.nix       | 12 +----
 .../python-modules/torch/source/default.nix   |  2 +-
 .../python-modules/torchao/default.nix        | 17 ++-----
 .../python-modules/txtorcon/default.nix       |  2 +-
 .../python-modules/typesense/default.nix      |  2 -
 .../python-modules/unicorn/default.nix        |  2 +-
 .../python-modules/vector/default.nix         |  4 --
 .../python-modules/watchdog/default.nix       | 13 -----
 .../python-modules/xgrammar/default.nix       |  2 +-
 .../python-modules/xmlsec/default.nix         |  6 ---
 .../ruby-modules/gem-config/default.nix       |  4 +-
 pkgs/servers/sql/mariadb/default.nix          | 13 ++---
 pkgs/test/default.nix                         | 10 ++--
 pkgs/tools/misc/hdf5/default.nix              |  6 +--
 pkgs/tools/misc/tdarr/node.nix                |  1 -
 pkgs/tools/misc/tdarr/server.nix              |  1 -
 .../package-management/akku/overrides.nix     |  3 --
 pkgs/tools/security/ghidra/build.nix          |  5 +-
 pkgs/top-level/all-packages.nix               | 44 +++--------------
 236 files changed, 262 insertions(+), 880 deletions(-)

diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index dce695d6fd2e..8b9cbcfb9832 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -98,7 +98,7 @@ in
 
           - nixpkgs.config.cudaSupport
           - nixpkgs.config.rocmSupport
-          - if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
+          - if stdenv.hostPlatform.isDarwin
 
           IFF multiple acceleration methods are found to be enabled or if you
           haven't set either `cudaSupport or rocmSupport` you will have to
diff --git a/pkgs/by-name/_7/_7kaa/package.nix b/pkgs/by-name/_7/_7kaa/package.nix
index cad0e77f4535..01484e610084 100644
--- a/pkgs/by-name/_7/_7kaa/package.nix
+++ b/pkgs/by-name/_7/_7kaa/package.nix
@@ -66,7 +66,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     autoupdate
   '';
 
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [
     "stackprotector"
   ];
 
diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index fdd517414828..26bd8cf0ed4a 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -92,6 +92,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     # needs additional work to support aarch64-darwin
     # due to usage of _DARWIN_NO_64_BIT_INODE
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
index 4271e2057e39..6c789e80bb02 100644
--- a/pkgs/by-name/ac/acpica-tools/package.nix
+++ b/pkgs/by-name/ac/acpica-tools/package.nix
@@ -45,9 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     # ACPICA emits packed structs that produce unaligned pointers. Apple's
     # arm64 linker rejects these under chained fixups; opt back into the
     # legacy fixup format so the link succeeds.
-    NIX_LDFLAGS = lib.optionalString (
-      stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-    ) "-no_fixup_chains";
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-no_fixup_chains";
 
     # i686 builds fail with hardening enabled (due to -Wformat-overflow). Disable
     # -Werror altogether to make this derivation less fragile to toolchain
diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 11512ff8e5c8..076f34e74b76 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -172,10 +172,6 @@ stdenv.mkDerivation (finalAttrs: {
               "TestS3FS.*"
               "TestS3FSGeneric.*"
               "TestS3FSHTTPS.*" # Needs Minio
-            ]
-            ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-              # https://github.com/apache/arrow/issues/41505
-              "TestAzuriteGeneric.Empty"
             ];
         in
         "-${lib.concatStringsSep ":" filteredTests}";
@@ -352,8 +348,6 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    # https://hydra.nixos.org/job/nixpkgs/unstable/arrow-cpp.x86_64-darwin/all
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
     description = "Cross-language development platform for in-memory data";
     homepage = "https://arrow.apache.org/docs/cpp/";
     changelog = "https://arrow.apache.org/release/${finalAttrs.version}.html";
diff --git a/pkgs/by-name/as/asl/package.nix b/pkgs/by-name/as/asl/package.nix
index d8696bc13cf4..4bd40c3c51b7 100644
--- a/pkgs/by-name/as/asl/package.nix
+++ b/pkgs/by-name/as/asl/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString (!buildDocs) ''
       substituteInPlace Makefile --replace "all: binaries docs" "all: binaries"
     ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace sysdefs.h --replace "x86_64" "aarch64"
     '';
 
diff --git a/pkgs/by-name/av/avalonia-ilspy/package.nix b/pkgs/by-name/av/avalonia-ilspy/package.nix
index ac02744718ea..ee26e230b28a 100644
--- a/pkgs/by-name/av/avalonia-ilspy/package.nix
+++ b/pkgs/by-name/av/avalonia-ilspy/package.nix
@@ -51,7 +51,7 @@ buildDotnetModule rec {
     bintools
     fixDarwinDylibNames
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
index 992d31348105..3a4c0b8de02b 100644
--- a/pkgs/by-name/ba/batmon/package.nix
+++ b/pkgs/by-name/ba/batmon/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "batmon";
     platforms = with lib.platforms; unix ++ windows;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ _6543 ];
   };
 })
diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index 13ea1b2659d0..662c8ed5dbcd 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -118,11 +118,6 @@ let
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-arm64";
           hash = "sha256-wfuZLSHa77wr0A4ZLF5DqH7qyOljYNXM2a5imoS+nGQ";
         }
-      else if stdenv.hostPlatform.system == "x86_64-darwin" then
-        fetchurl {
-          url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-darwin-x86_64";
-          hash = "sha256-qAb9s6R5+EbqVfWHUT7sk1sOrbDEPv4EhgXH7nC46Zw=";
-        }
       else
         fetchurl {
           # stdenv.hostPlatform.system == "aarch64-darwin"
@@ -284,12 +279,12 @@ let
 
   platforms = lib.platforms.linux ++ lib.platforms.darwin;
 
-  inherit (stdenv.hostPlatform) isDarwin isAarch64;
+  inherit (stdenv.hostPlatform) isDarwin;
 
   system = if isDarwin then "darwin" else "linux";
 
   # on aarch64 Darwin, `uname -m` returns "arm64"
-  arch = with stdenv.hostPlatform; if isDarwin && isAarch64 then "arm64" else parsed.cpu.name;
+  arch = if isDarwin then stdenv.hostPlatform.darwinArch else stdenv.hostPlatform.parsed.cpu.name;
 
   bazelRC = writeTextFile {
     name = "bazel-rc";
diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
index 5c0609ec4cf1..5e70ea63142d 100644
--- a/pkgs/by-name/ba/bazel_8/package.nix
+++ b/pkgs/by-name/ba/bazel_8/package.nix
@@ -36,12 +36,13 @@
 
 let
   inherit (callPackage ./build-support/patching.nix { }) addFilePatch;
-  inherit (stdenv.hostPlatform) isDarwin isAarch64;
+  inherit (stdenv.hostPlatform) isDarwin;
 
   bazelSystem = if isDarwin then "darwin" else "linux";
 
   # on aarch64 Darwin, `uname -m` returns "arm64"
-  bazelArch = if isDarwin && isAarch64 then "arm64" else stdenv.hostPlatform.parsed.cpu.name;
+  bazelArch =
+    if isDarwin then stdenv.hostPlatform.darwinArch else stdenv.hostPlatform.parsed.cpu.name;
 
   src = fetchzip {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 70ebc60e7a66..627d92408c22 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -34,7 +34,7 @@
 
 let
   inherit (callPackage ./build-support/patching.nix { }) addFilePatch;
-  inherit (stdenv.hostPlatform) isDarwin isAarch64;
+  inherit (stdenv.hostPlatform) isDarwin;
 
   defaultShellUtils =
     # Keep this list conservative. For more exotic tools, prefer to use
@@ -85,7 +85,8 @@ let
   bazelSystem = if isDarwin then "darwin" else "linux";
 
   # on aarch64 Darwin, `uname -m` returns "arm64"
-  bazelArch = if isDarwin && isAarch64 then "arm64" else stdenv.hostPlatform.parsed.cpu.name;
+  bazelArch =
+    if isDarwin then stdenv.hostPlatform.darwinArch else stdenv.hostPlatform.parsed.cpu.name;
 
   src = fetchzip {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
index 130894cd6d09..1b9612fdd131 100644
--- a/pkgs/by-name/bi/bic/package.nix
+++ b/pkgs/by-name/bi/bic/package.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ hexagonal-sun ];
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/bi/bicep-lsp/package.nix b/pkgs/by-name/bi/bicep-lsp/package.nix
index 12d948f10bfe..29488f90efcb 100644
--- a/pkgs/by-name/bi/bicep-lsp/package.nix
+++ b/pkgs/by-name/bi/bicep-lsp/package.nix
@@ -43,7 +43,7 @@ buildDotnetModule rec {
     stdenv.cc.cc.lib
   ];
 
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64); # mono is not available on aarch64-darwin
+  doCheck = !stdenv.hostPlatform.isDarwin; # mono is not available on aarch64-darwin
 
   meta = {
     description = "Domain Specific Language (DSL) for deploying Azure resources declaratively";
diff --git a/pkgs/by-name/bi/bitcoin-knots/package.nix b/pkgs/by-name/bi/bitcoin-knots/package.nix
index c9164397ef75..26eeabd1da65 100644
--- a/pkgs/by-name/bi/bitcoin-knots/package.nix
+++ b/pkgs/by-name/bi/bitcoin-knots/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
     gnupg
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ]
   ++ lib.optionals withGui [
diff --git a/pkgs/by-name/bi/bitcoin/package.nix b/pkgs/by-name/bi/bitcoin/package.nix
index c56669f26f38..86ba77d79989 100644
--- a/pkgs/by-name/bi/bitcoin/package.nix
+++ b/pkgs/by-name/bi/bitcoin/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
     gnupg
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     autoSignDarwinBinariesHook
   ]
   ++ lib.optionals withGui [ qt6.wrapQtAppsHook ];
diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index 9a0d3c9d34d5..9748f7a255de 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -74,13 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     export NIX_LDFLAGS="$NIX_LDFLAGS -T $TMP/openbsd.ldscript"
   '';
 
-  # `gctest` fails under x86_64 emulation on aarch64-darwin
-  # and also on aarch64-linux (qemu-user)
-  doCheck =
-    !(
-      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
-      || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
-    );
+  # `gctest` fails on aarch64-linux under qemu-user.
+  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/bu/buildkite-cli/package.nix b/pkgs/by-name/bu/buildkite-cli/package.nix
index d9e28154027f..73bb4cd57f4e 100644
--- a/pkgs/by-name/bu/buildkite-cli/package.nix
+++ b/pkgs/by-name/bu/buildkite-cli/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   gitMinimal,
@@ -42,11 +41,6 @@ buildGoModule (finalAttrs: {
         "TestResolvePipelinesFromPath"
         "TestPreflightCmd_Run"
         "TestSnapshotContext_CancelsPush"
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-        # Expected timeout error but got none
-        "TestPollJobStatus"
-        "TestPollJobStatusTimeout"
       ];
     in
     [
diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
index 74167a55ccdf..e6b302727010 100644
--- a/pkgs/by-name/ca/cabinpkg/package.nix
+++ b/pkgs/by-name/ca/cabinpkg/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation rec {
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = {
-    broken = (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
     homepage = "https://cabinpkg.com";
     description = "Package manager and build system for C++";
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/ca/cakelisp/package.nix b/pkgs/by-name/ca/cakelisp/package.nix
index 14670c844564..860d4bfd7998 100644
--- a/pkgs/by-name/ca/cakelisp/package.nix
+++ b/pkgs/by-name/ca/cakelisp/package.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
     maintainers = [ lib.maintainers.sbond75 ];
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/ca/cargo-watch/package.nix b/pkgs/by-name/ca/cargo-watch/package.nix
index e7f66426c570..b5244e772488 100644
--- a/pkgs/by-name/ca/cargo-watch/package.nix
+++ b/pkgs/by-name/ca/cargo-watch/package.nix
@@ -18,13 +18,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-4AVZ747d6lOjxHN+co0A7APVB5Xj6g5p/Al5fLbgPnc=";
 
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) {
-    NIX_LDFLAGS = toString [
-      "-framework"
-      "AppKit"
-    ];
-  };
-
   # `test with_cargo` tries to call cargo-watch as a cargo subcommand
   # (calling cargo-watch with command `cargo watch`)
   preCheck = ''
diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index f9a1a7e58402..66bf23b3947b 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -75,13 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ ctestCheckHook ] ++ lib.optional mpiSupport mpiCheckPhaseHook;
 
-  disabledTests =
-    lib.optionals (fortranSupport || stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
-      [
-        # unexpected fortran binding symbol *__iso_c_binding_C_ptr
-        # unexpected symbol in libc++ from darwin sdk
-        "catalyst-abi-nm"
-      ];
+  disabledTests = lib.optionals fortranSupport [
+    # unexpected fortran binding symbol *__iso_c_binding_C_ptr
+    "catalyst-abi-nm"
+  ];
 
   pythonImportsCheck = [ "catalyst" ];
 
diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index 347904227bf2..a562abe4d1dd 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -135,10 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
       natsukium
     ];
     mainProgram = "catboost";
-    broken =
-      # See: <https://github.com/catboost/catboost/issues/2755>
-      cudaSupport
-      # /nix/store/hzxiynjmmj35fpy3jla7vcqwmzj9i449-Libsystem-1238.60.2/include/sys/_types/_mbstate_t.h:31:9: error: unknown type name '__darwin_mbstate_t'
-      || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+    # See: https://github.com/catboost/catboost/issues/2755
+    broken = cudaSupport;
   };
 })
diff --git a/pkgs/by-name/cd/cdrtools/package.nix b/pkgs/by-name/cd/cdrtools/package.nix
index ed58c6e850cb..52fcaf66825c 100644
--- a/pkgs/by-name/cd/cdrtools/package.nix
+++ b/pkgs/by-name/cd/cdrtools/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-std=gnu89" # Isn't compatible with C23
     ]
     # https://github.com/macports/macports-ports/commit/656932616eebe60f4e8cfd96d8268801dad8224d
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-DNO_SCANSTACK"
     ]
   );
diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
index c1d6985d6d88..7afa09ab5eaa 100644
--- a/pkgs/by-name/ce/certdump/package.nix
+++ b/pkgs/by-name/ce/certdump/package.nix
@@ -35,6 +35,6 @@ buildDotnetModule {
     '';
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.baloo ];
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
index 645746d78052..e9aa739a8cc8 100644
--- a/pkgs/by-name/ch/chez/package.nix
+++ b/pkgs/by-name/ch/chez/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals stdenv.hostPlatform.isDarwin [
       cctools
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.autoSignDarwinBinariesHook
     ];
 
diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index e34ffb994240..5fa68d5082f6 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -84,22 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
         #    https://github.com/NixOS/nixpkgs/issues/214945 discusses this issue.
         #
         # As a temporary fix, we disabled these tests when using clang stdenv
-        lib.optionals stdenv.cc.isClang [ "CIRCT :: Target/ExportSystemC/.*\\.mlir" ]
-        # Disable some tests on x86_64-darwin
-        ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
-          # These test seem to pass on hydra (rosetta) but not on x86_64-darwin machines
-          "CIRCT :: Target/ExportSMTLIB/.*\\.mlir"
-          "CIRCT :: circt-bmc/.*\\.mlir"
-          # These tests were having issues on rosetta
-          "CIRCT :: Dialect/.*/Reduction/.*\\.mlir"
-          "CIRCT :: Dialect/SMT/.*\\.mlir"
-          "CIRCT :: circt-as-dis/.*\\.mlir"
-          "CIRCT :: circt-reduce/.*\\.mlir"
-          "CIRCT :: circt-test/basic.mlir"
-          "CIRCT :: firld/.*\\.mlir"
-          "CIRCT :: Tools/domaintool/clock-spec-json.mlir"
-        ]
-        ++ [
+        lib.optionals stdenv.cc.isClang [ "CIRCT :: Target/ExportSystemC/.*\\.mlir" ] ++ [
           # Temporarily disable for bump: https://github.com/llvm/circt/issues/8000
           "CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Compose.fir"
           "CIRCT :: Dialect/FIRRTL/SFCTests/ExtractSeqMems/Simple2.fir"
diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 036e4160064e..32d6a41fb699 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -96,13 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  # workaround for build issue, happens only x86_64-darwin, not aarch64-darwin
-  # ccan/ccan/fdpass/fdpass.c:16:8: error: variable length array folded to constant array as an extension [-Werror,-Wgnu-folding-constant]
-  #                 char buf[CMSG_SPACE(sizeof(fd))];
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-  ) "-Wno-error=gnu-folding-constant";
-
   passthru.updateScript = ./update.sh;
 
   meta = {
diff --git a/pkgs/by-name/de/dejagnu/package.nix b/pkgs/by-name/de/dejagnu/package.nix
index c97753f7d780..85333e550652 100644
--- a/pkgs/by-name/de/dejagnu/package.nix
+++ b/pkgs/by-name/de/dejagnu/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   configureScript = "../configure";
 
-  doCheck = !(with stdenv.hostPlatform; isDarwin && isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   # Note: The test-suite *requires* /dev/pts among the `build-chroot-dirs' of
   # the build daemon when building in a chroot.  See
diff --git a/pkgs/by-name/di/diffutils/package.nix b/pkgs/by-name/di/diffutils/package.nix
index 8684bdaeddec..10777df19e70 100644
--- a/pkgs/by-name/di/diffutils/package.nix
+++ b/pkgs/by-name/di/diffutils/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   enableParallelBuilding = true;
 
-  # Disable stack-related gnulib tests on x86_64-darwin because they have problems running under
-  # Rosetta 2: test-c-stack hangs, test-sigsegv-catch-stackoverflow and test-sigaction fail.
   # Disable all gnulib tests when building on Darwin due to test-nl_langinfo-mt failure
   # known by upstream https://www.mail-archive.com/bug-gnulib@gnu.org/msg50806.html
   postPatch =
@@ -55,9 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       ''
         sed -i 's:gnulib-tests::g' Makefile.in
       ''
-    else if
-      ((stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) || (stdenv.hostPlatform.isAarch32))
-    then
+    else if stdenv.hostPlatform.isAarch32 then
       ''
         sed -i -E 's:[[:space:]]test-c-stack2?\.sh::g' gnulib-tests/Makefile.in
         sed -i -E 's:[[:space:]]test-sigsegv-catch-stackoverflow[12]\$\(EXEEXT\)::g' gnulib-tests/Makefile.in
diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index 9372713c7ae0..60d30ac9f959 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -40,7 +40,7 @@
     (lib.cmakeBool "USE_AVX_INSTRUCTIONS" avxSupport)
     (lib.cmakeBool "DLIB_USE_CUDA" cudaSupport)
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "USE_NEON_INSTRUCTIONS" false)
   ]
   ++ lib.optionals cudaSupport [
diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
index 6c70caaefaa5..4d033bbba9f3 100644
--- a/pkgs/by-name/dm/dmd/generic.nix
+++ b/pkgs/by-name/dm/dmd/generic.nix
@@ -235,8 +235,5 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "i686-linux"
     ];
-    # ld: section __DATA/__thread_bss has type zero-fill but non-zero file offset file '/private/tmp/nix-build-dmd-2.109.1.drv-0/.rdmd-301/rdmd-build.d-A1CF043A7D87C5E88A58F3C0EF5A0DF7/objs/build.o' for architecture x86_64
-    # clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
diff --git a/pkgs/by-name/do/dockutil/package.nix b/pkgs/by-name/do/dockutil/package.nix
index d573cf585df6..2ad06c52b17c 100644
--- a/pkgs/by-name/do/dockutil/package.nix
+++ b/pkgs/by-name/do/dockutil/package.nix
@@ -9,9 +9,7 @@
   swiftpm2nix,
   libarchive,
   p7zip,
-  # Building from source on x86_64 fails (among other things) due to:
-  # error: cannot load underlying module for 'Darwin'
-  fromSource ? (stdenv.system != "x86_64-darwin"),
+  fromSource ? true,
 }:
 
 let
diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
index e23895064382..d2e9677df84e 100644
--- a/pkgs/by-name/ec/echidna/package.nix
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -97,7 +97,7 @@ haskellPackages.mkDerivation rec {
   postInstall =
     with haskellPackages;
     # https://github.com/NixOS/nixpkgs/pull/304352
-    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
       remove-references-to -t ${warp.out} "$out/bin/echidna"
       remove-references-to -t ${wreq.out} "$out/bin/echidna"
     ''
diff --git a/pkgs/by-name/ed/edk2-uefi-shell/package.nix b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
index 47ad2e5196b2..bcb59b8bea0a 100644
--- a/pkgs/by-name/ed/edk2-uefi-shell/package.nix
+++ b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
@@ -56,6 +56,6 @@ edk2.mkDerivation "ShellPkg/ShellPkg.dsc" (finalAttrs: {
       LunNova
       mjoerg
     ];
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/el/elements/package.nix b/pkgs/by-name/el/elements/package.nix
index 33c5fde1127c..ccaaf190f008 100644
--- a/pkgs/by-name/el/elements/package.nix
+++ b/pkgs/by-name/el/elements/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ hexdump ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ]
   ++ lib.optionals withGui [ qt5.wrapQtAppsHook ];
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # fix "Killed: 9  test/test_bitcoin"
   # https://github.com/NixOS/nixpkgs/issues/179474
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [
     "fortify"
     "stackprotector"
   ];
diff --git a/pkgs/by-name/fl/flopoco/package.nix b/pkgs/by-name/fl/flopoco/package.nix
index 1455ce84dc2d..d15a2cfa8aa8 100644
--- a/pkgs/by-name/fl/flopoco/package.nix
+++ b/pkgs/by-name/fl/flopoco/package.nix
@@ -46,10 +46,6 @@ stdenv.mkDerivation {
     })
   ];
 
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    sed -i "s/-pg//g" {,src/Apps/TaMaDi/}CMakeLists.txt
-  '';
-
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/fm/fmi-reference-fmus/package.nix b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
index e23d33330e52..4d4771f3bfbc 100644
--- a/pkgs/by-name/fm/fmi-reference-fmus/package.nix
+++ b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     # CMakeLists.txt explicitly states support for aarch64-darwin, but
     # the build fails in a Nix environment. C.f.
     # <https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2851958172>.
-    broken = with stdenv.hostPlatform; isAarch64 && isDarwin;
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Functional Mock-up Units for development, testing and debugging";
     homepage = "https://github.com/modelica/Reference-FMUs";
     license = lib.licenses.bsd2;
diff --git a/pkgs/by-name/fv/fverb/package.nix b/pkgs/by-name/fv/fverb/package.nix
index 0328cddf74cb..3f9a78c06f6d 100644
--- a/pkgs/by-name/fv/fverb/package.nix
+++ b/pkgs/by-name/fv/fverb/package.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     # clang++: error: unsupported option '-mfpu=' for target 'arm64-apple-darwin'
     # clang++: error: unsupported option '-mfloat-abi=' for target 'arm64-apple-darwin'
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/fx/fx/package.nix b/pkgs/by-name/fx/fx/package.nix
index 770a6817b883..c8fb83aa14f4 100644
--- a/pkgs/by-name/fx/fx/package.nix
+++ b/pkgs/by-name/fx/fx/package.nix
@@ -32,11 +32,6 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/fx --comp zsh)
   '';
 
-  checkFlags = lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
-    # flaky only on x86_64 darwin, https://hydra.nixos.org/build/319903711
-    "-skip=^TestSearchCaching"
-  ];
-
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
index c76a49d4357c..ce3ab36c637d 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
@@ -4,10 +4,6 @@
   fetchurl,
   ncurses5,
   libxcrypt-legacy,
-  xz,
-  zstd,
-  makeBinaryWrapper,
-  darwin,
 }:
 
 let
@@ -41,11 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./info-fix.patch
   ];
 
-  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    makeBinaryWrapper
-    darwin.sigtool
-  ];
-
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
@@ -60,32 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Set RPATH before the interpreter to work around a patchelf bug:
   # https://github.com/NixOS/patchelf/issues/674
-  preFixup =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      find $out -type f | while read f; do
-        patchelf "$f" > /dev/null 2>&1 || continue
-        patchelf --set-rpath ${
-          lib.makeLibraryPath [
-            "$out"
-            stdenv.cc.cc
-            ncurses5
-            libxcrypt-legacy
-          ]
-        } "$f" || true
-        patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
-      done
-    ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      find "$out" -executable -type f | while read executable; do
-        ( \
-          install_name_tool \
-            -change "/usr/local/opt/zstd/lib/libzstd.1.dylib" "${lib.getLib zstd}/lib/libzstd.1.dylib" \
-            -change "/usr/local/opt/xz/lib/liblzma.5.dylib" "${lib.getLib xz}/lib/liblzma.5.dylib" \
-            "$executable" \
-          && codesign -f -s - "$executable" \
-        ) || true
-      done
-    '';
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    find $out -type f | while read f; do
+      patchelf "$f" > /dev/null 2>&1 || continue
+      patchelf --set-rpath ${
+        lib.makeLibraryPath [
+          "$out"
+          stdenv.cc.cc
+          ncurses5
+          libxcrypt-legacy
+        ]
+      } "$f" || true
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
+    done
+  '';
 
   meta = {
     description = "Pre-built GNU toolchain from ARM Cortex-M & Cortex-R processors";
diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 9fb0081b3197..10e2182d8125 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -16,8 +16,7 @@
   useNetCDF ? (!useMinimalFeatures),
   usePoppler ? (!useMinimalFeatures),
   usePostgres ? (!useMinimalFeatures),
-  useTiledb ?
-    (!useMinimalFeatures) && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64),
+  useTiledb ? (!useMinimalFeatures),
 
   ant,
   armadillo,
diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 7a36ca783523..592afe0fe227 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
 
   # Workaround for Apple Silicon, configurePlatforms must be disabled
-  configurePlatforms = optionals (!(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) [
+  configurePlatforms = optionals (!stdenv.hostPlatform.isDarwin) [
     "build"
     "host"
     "target"
@@ -191,9 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"
   ++ optional (!hostCpuOnly) "--enable-targets=all"
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
-  ++ optional (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "--target=x86_64-apple-darwin";
+  ++ optional stdenv.hostPlatform.isDarwin "--target=x86_64-apple-darwin";
 
   postInstall = ''
     # Remove Info files already provided by Binutils and other packages.
diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index c32fd5d6ba6e..5471dd51fa2f 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchzip,
   nodejs,
-  sysctl,
   writableTmpDirAsHomeHook,
   nix-update-script,
   ripgrep,
@@ -72,9 +71,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     writableTmpDirAsHomeHook
-  ]
-  ++ lib.optionals (with stdenvNoCC.hostPlatform; isDarwin && isx86_64) [
-    sysctl
   ];
 
   # versionCheckHook cannot be used because it assumes the executable is hermetic,
diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 7abde2aca165..7d34f8ee7afb 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -23,11 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # https://github.com/libgeos/geos/issues/930
-  cmakeFlags = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;unit-geom-Envelope"
-  ];
-
   doCheck = true;
 
   passthru.tests = {
diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index a00552bf28fe..925e0b94dcb1 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -50,9 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-lispdir=${lispDir}"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "--build=x86_64-apple-darwin"
-  ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     # Tries to run ./engine/gforth-ll
     "--without-check"
diff --git a/pkgs/by-name/gh/ghostie/package.nix b/pkgs/by-name/gh/ghostie/package.nix
index aab545e2f0c3..594e859c92d3 100644
--- a/pkgs/by-name/gh/ghostie/package.nix
+++ b/pkgs/by-name/gh/ghostie/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/attriaayush/ghostie/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
-    broken = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin;
     mainProgram = "ghostie";
   };
 })
diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
index d408fd3fa2f7..a0bee176b0a9 100644
--- a/pkgs/by-name/gi/git-spice/package.nix
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -36,12 +36,6 @@ buildGoModule (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  preCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    # timeout
-    rm testdata/script/branch_submit_remote_prompt.txt
-    rm testdata/script/branch_submit_multiple_pr_templates.txt
-  '';
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd gs \
       --bash <($out/bin/gs shell completion bash) \
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index e4404ea00bb3..3b1d0f57ad8e 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -597,7 +597,7 @@ stdenv.mkDerivation (finalAttrs: {
     # not ok 1 - populate workdir (with 2.33.1 on x86_64-darwin)
     disable_test t5003-archive-zip
   ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     disable_test t7527-builtin-fsmonitor
   ''
   +
diff --git a/pkgs/by-name/gi/github-copilot-intellij-agent/package.nix b/pkgs/by-name/gi/github-copilot-intellij-agent/package.nix
index 0748ab05d59d..6a7c22b12a9c 100644
--- a/pkgs/by-name/gi/github-copilot-intellij-agent/package.nix
+++ b/pkgs/by-name/gi/github-copilot-intellij-agent/package.nix
@@ -24,10 +24,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/bin
     unzip -p $src github-copilot-intellij/copilot-agent/bin/copilot-agent-${
-      if stdenv.hostPlatform.isDarwin then
-        (if stdenv.hostPlatform.isAarch64 then "macos-arm64" else "macos")
-      else
-        "linux"
+      if stdenv.hostPlatform.isDarwin then "macos-arm64" else "linux"
     } | install -m755 /dev/stdin $out/bin/copilot-agent
 
     runHook postInstall
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index ac61119269a8..f5bb90f528c1 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -128,7 +128,7 @@ buildDotnetModule (finalAttrs: {
     # needed for `uname`
     coreutils
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/gi/gitit/package.nix b/pkgs/by-name/gi/gitit/package.nix
index 9d874e817483..fbaf695d37a9 100644
--- a/pkgs/by-name/gi/gitit/package.nix
+++ b/pkgs/by-name/gi/gitit/package.nix
@@ -26,7 +26,7 @@ let
   # Removes erroneous references from dead code that GHC can't eliminate
   aarch64DarwinFix = overrideCabal (
     drv:
-    lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
+    lib.optionalAttrs stdenv.hostPlatform.isDarwin {
       postInstall = ''
         ${drv.postInstall or ""}
         remove-references-to -t ${haskellPackages.HTTP} "$out/bin/gitit"
diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 989be3a944d6..5c23929799e4 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
 
   fetchFromGitHub,
@@ -53,26 +52,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::escript_success_with_dependency"
     # checks files that would be gitignored, but we're not in a git repo
     "--skip=tests::all_files_have_copyright_notice"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Snapshot tests fail because a warning is shown on stdout
-    # warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
-    #   https://github.com/oven-sh/bun/releases/download/bun-v1.3.1/bun-darwin-x64-baseline.zip
-    "--skip=tests::output::echo_bitarray"
-    "--skip=tests::output::echo_bool"
-    "--skip=tests::output::echo_charlist"
-    "--skip=tests::output::echo_circular_reference"
-    "--skip=tests::output::echo_custom_type"
-    "--skip=tests::output::echo_float"
-    "--skip=tests::output::echo_function"
-    "--skip=tests::output::echo_importing_module_named_inspect"
-    "--skip=tests::output::echo_int"
-    "--skip=tests::output::echo_list"
-    "--skip=tests::output::echo_nil"
-    "--skip=tests::output::echo_singleton"
-    "--skip=tests::output::echo_string"
-    "--skip=tests::output::echo_tuple"
-    "--skip=tests::output::echo_with_message"
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/gn/gnugrep/package.nix b/pkgs/by-name/gn/gnugrep/package.nix
index 03b965b7268b..191b30fd6125 100644
--- a/pkgs/by-name/gn/gnugrep/package.nix
+++ b/pkgs/by-name/gn/gnugrep/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Some gnulib tests fail
   # - on Musl: https://github.com/NixOS/nixpkgs/pull/228714
-  # - on x86_64-darwin: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1576826330
   # - when building on Darwin (cross-compilation): test-nl_langinfo-mt fails
   postPatch = lib.optionalString (stdenv.hostPlatform.isMusl || stdenv.buildPlatform.isDarwin) ''
     substituteInPlace Makefile.in --replace-fail "gnulib-tests" ""
@@ -59,12 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # cygwin: FAIL: multibyte-white-space
   # freebsd: FAIL mb-non-UTF8-performance
-  # x86_64-darwin: fails 'stack-overflow' tests on Rosetta 2 emulator
   # aarch32: fails 'stack-overflow' when run on qemu under x86_64
   doCheck =
     !stdenv.hostPlatform.isCygwin
     && !stdenv.hostPlatform.isFreeBSD
-    && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
     && !stdenv.buildPlatform.isRiscV64
     && !stdenv.hostPlatform.isAarch32;
 
diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index d1bc89c818d8..02fc8ad8e920 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -3,7 +3,6 @@
   # version that mockery supports rather than buildGoLatestModule.
   # This should be bumped when a mockery release includes support for a new version of Go.
   lib,
-  stdenv,
   buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
@@ -82,12 +81,6 @@ buildGo127Module (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
-    ${
-      # TestRemoteTemplates/schema_validation_OK fails only on x86_64-darwin
-      (lib.optionalString (
-        stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86
-      ) "rm -rf e2e/test_remote_templates/")
-    }
     # run unit tests and e2e tests plus pre-gen necessary mocks
     task test.ci
 
diff --git a/pkgs/by-name/gr/groestlcoin/package.nix b/pkgs/by-name/gr/groestlcoin/package.nix
index c5d4818514a8..fcc2a35288f1 100644
--- a/pkgs/by-name/gr/groestlcoin/package.nix
+++ b/pkgs/by-name/gr/groestlcoin/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     installShellFiles
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ]
   ++ lib.optionals withGui [ qt5.wrapQtAppsHook ];
diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index 12e4f7024d85..57032714ce70 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -196,9 +196,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "vulkan" vulkanSupport)
     (lib.mesonEnable "print-cups" cupsSupport)
     (lib.mesonBool "x11-backend" x11Support)
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64) [
-    "-Dmedia-gstreamer=disabled" # requires gstreamer-gl
   ];
 
   doCheck = false; # needs X11
diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index ca85b78132cc..8e5acb96812b 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenvNoCC,
   lib,
   protobuf,
   rustPlatform,
@@ -39,9 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ openssl ];
 
   env = {
-    NIX_LDFLAGS = lib.optionalString (
-      with stdenvNoCC.hostPlatform; (isDarwin && isx86_64)
-    ) "-framework AppKit";
     OPENSSL_NO_VENDOR = true;
     PROTOC = "${lib.getExe pkgsBuildHost.protobuf}";
   };
diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 5664c4d6c203..08b0dbd696f6 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -83,6 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = [ ];
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
index 58eadd924ce8..e40567f58b9e 100644
--- a/pkgs/by-name/gz/gz-math/package.nix
+++ b/pkgs/by-name/gz/gz-math/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.python
   ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Non-deterministic random tests fail on aarch64-darwin
     "GaussMarkovProcess_TEST.rb"
     "Rand_TEST.rb"
diff --git a/pkgs/by-name/hc/hci/package.nix b/pkgs/by-name/hc/hci/package.nix
index 2429e32d1d76..b8fdfb2c3032 100644
--- a/pkgs/by-name/hc/hci/package.nix
+++ b/pkgs/by-name/hc/hci/package.nix
@@ -45,13 +45,9 @@ let
         addBuildTools [ makeWrapper ]
           # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
           (
-            (
-              if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-                lib.id
-              else
-                haskell.lib.compose.justStaticExecutables
+            (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables) (
+              haskellPackages.hercules-ci-cli.override overrides
             )
-              (haskellPackages.hercules-ci-cli.override overrides)
           )
       );
 in
diff --git a/pkgs/by-name/he/hercules-ci-agent/package.nix b/pkgs/by-name/he/hercules-ci-agent/package.nix
index 00a0fc7cfad3..103b86a53f9a 100644
--- a/pkgs/by-name/he/hercules-ci-agent/package.nix
+++ b/pkgs/by-name/he/hercules-ci-agent/package.nix
@@ -28,7 +28,7 @@ let
     overrideCabal (o: {
       postInstall = ''
         ${o.postInstall or ""}
-        ${lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+        ${lib.optionalString stdenv.hostPlatform.isDarwin ''
           remove-references-to -t ${haskellPackages.hercules-ci-cnix-expr} $out/bin/hercules-ci-agent
           remove-references-to -t ${haskellPackages.hercules-ci-cnix-expr} $out/bin/hercules-ci-agent-worker
         ''}
diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
index 58ed7373d0fd..1bbf1742bad8 100644
--- a/pkgs/by-name/il/ilspycmd/package.nix
+++ b/pkgs/by-name/il/ilspycmd/package.nix
@@ -22,7 +22,7 @@ buildDotnetModule (finalAttrs: {
   nativeBuildInputs = [
     powershell
   ]
-  ++ lib.optionals (stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
index bd536931b852..72c8520aea40 100644
--- a/pkgs/by-name/in/inform7/package.nix
+++ b/pkgs/by-name/in/inform7/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken =
-      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
-      || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   };
 }
diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
index 089d1669572a..25ff6ed5bee1 100644
--- a/pkgs/by-name/in/inngest/package.nix
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -104,6 +104,6 @@ buildGoModule (finalAttrs: {
       kikos0
     ];
     mainProgram = "inngest";
-    platforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/io/iozone/package.nix b/pkgs/by-name/io/iozone/package.nix
index 510489a16a99..8b554ac0ea71 100644
--- a/pkgs/by-name/io/iozone/package.nix
+++ b/pkgs/by-name/io/iozone/package.nix
@@ -11,8 +11,6 @@ let
       "linux"
     else if stdenv.hostPlatform.system == "x86_64-linux" then
       "linux-AMD64"
-    else if stdenv.hostPlatform.system == "x86_64-darwin" then
-      "macosx"
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       "linux-arm"
     # iozone has no riscv64 so use linux
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 112dbfc00805..aa2b19b6fc2f 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -245,10 +245,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -r heaps
   ''
-  + lib.optionalString (stdenv.hostPlatform.system == "x86_64-darwin") ''
-    substituteInPlace lib/scripts/isabelle-platform \
-      --replace-fail 'ISABELLE_APPLE_PLATFORM64=arm64-darwin' ""
-  ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     arch=${
       if stdenv.hostPlatform.system == "aarch64-linux" then "arm64-linux" else stdenv.hostPlatform.system
diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
index e8d99bf3996e..817f1f1fe850 100644
--- a/pkgs/by-name/ja/jameica/package.nix
+++ b/pkgs/by-name/ja/jameica/package.nix
@@ -22,8 +22,6 @@ let
       "linux64"
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       "linux-arm64"
-    else if stdenv.hostPlatform.system == "x86_64-darwin" then
-      "macos64"
     else if stdenv.hostPlatform.system == "aarch64-darwin" then
       "macos-aarch64"
     else
diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 56c26cc29d1b..353a43bbacfc 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -87,10 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   # https://sources.debian.org/src/jemalloc/5.3.0-3/debian/rules/
   ++ [
     "--with-lg-page=${toString pageSizeMap."${toString pageSizeKiB}"}"
-  ]
-  # See https://github.com/jemalloc/jemalloc/issues/1997
-  # Using a value of 48 should work on both emulated and native x86_64-darwin.
-  ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--with-lg-vaddr=48";
+  ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=array-bounds";
 
diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
index 1204eb46cc68..2aafd5c367c7 100644
--- a/pkgs/by-name/ju/julec/package.nix
+++ b/pkgs/by-name/ju/julec/package.nix
@@ -13,8 +13,6 @@ let
       "linux-arm64.cpp"
     else if clangStdenv.hostPlatform.system == "i686-linux" then
       "linux-i386.cpp"
-    else if clangStdenv.hostPlatform.system == "x86_64-darwin" then
-      "darwin-amd64.cpp"
     else if clangStdenv.hostPlatform.system == "aarch64-darwin" then
       "darwin-arm64.cpp"
     else
diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index c354f2441e8f..1fb2a8b6b23c 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-PkYDJK2oGl+siCG9p4R8shC0e5BhGFdJsc+ksL9J5zw=";
 
   # TODO investigate why some config tests are failing
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   # For arch != x86
   # {"level":"fatal","error":"could not create any of the following paths: /homeless-shelter/.config, /etc/xdg","time":"2022-06-28T15:52:36Z","message":"Unable to create configuration directory for k9s"}
diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index 0ff130ae0eab..f7e4ef29010d 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -102,7 +102,7 @@ let
         # RocksDB's startup path via unique_ptr<T[]> bounds checks.
         hardeningDisable =
           (oldAttrs.hardeningDisable or [ ])
-          ++ (lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+          ++ (lib.optionals stdenv.hostPlatform.isDarwin [
             "libcxxhardeningfast"
           ]);
       });
diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index c0de4ce76a46..2e03a1e46a75 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Configure stage fails on aarch64-darwin otherwise, due to either clang 11 or gfortran 10.
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [
     "stackprotector"
   ];
 
diff --git a/pkgs/by-name/la/lapack/package.nix b/pkgs/by-name/la/lapack/package.nix
index ba24b000b827..41ad359d895e 100644
--- a/pkgs/by-name/la/lapack/package.nix
+++ b/pkgs/by-name/la/lapack/package.nix
@@ -50,10 +50,6 @@ stdenv.mkDerivation {
     implementation = lapackImplementation;
   };
 
-  # TODO: drop this forced rebuild, as it was needed just once.
-  rebuild_salt =
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then "J4AQ" else null;
-
   dontBuild = true;
   dontConfigure = true;
   unpackPhase = "src=$PWD";
diff --git a/pkgs/by-name/lc/lcdproc/package.nix b/pkgs/by-name/lc/lcdproc/package.nix
index 306126129217..0d9cc9cf5987 100644
--- a/pkgs/by-name/lc/lcdproc/package.nix
+++ b/pkgs/by-name/lc/lcdproc/package.nix
@@ -88,6 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = lib.platforms.unix;
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/ld/ldc/bootstrap.nix b/pkgs/by-name/ld/ldc/bootstrap.nix
index 8652ac18c47b..12264240dab8 100644
--- a/pkgs/by-name/ld/ldc/bootstrap.nix
+++ b/pkgs/by-name/ld/ldc/bootstrap.nix
@@ -12,8 +12,7 @@
 let
   inherit (stdenv) hostPlatform;
   OS = if hostPlatform.isDarwin then "osx" else hostPlatform.parsed.kernel.name;
-  ARCH =
-    if hostPlatform.isDarwin && hostPlatform.isAarch64 then "arm64" else hostPlatform.parsed.cpu.name;
+  ARCH = if hostPlatform.isDarwin then hostPlatform.darwinArch else hostPlatform.parsed.cpu.name;
   version = "1.42.0";
   hashes = {
     # Get these from `nix store prefetch-file https://github.com/ldc-developers/ldc/releases/download/v1.19.0/ldc2-1.19.0-osx-x86_64.tar.xz` etc..
diff --git a/pkgs/by-name/li/libffi_3_3/package.nix b/pkgs/by-name/li/libffi_3_3/package.nix
index 791799bc3337..c275ed085da7 100644
--- a/pkgs/by-name/li/libffi_3_3/package.nix
+++ b/pkgs/by-name/li/libffi_3_3/package.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ armeenm ];
     platforms = lib.platforms.all;
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index b78c294706fb..0b3c35895961 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -55,9 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-libgpg-error-prefix=${libgpg-error.dev}"
   ]
-  ++ lib.optional (
-    stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
-  ) "--disable-asm" # for darwin see https://dev.gnupg.org/T5157
+  ++ lib.optional (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isDarwin) "--disable-asm" # for darwin see https://dev.gnupg.org/T5157
   # Fix undefined reference errors with version script under LLVM.
   ++ lib.optional (
     stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index 2e4fd20dd83a..4d049173991a 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Indirectly: https://bugs.freedesktop.org/show_bug.cgi?id=35268
     ++ lib.optional stdenv.hostPlatform.isMusl "--disable-tls"
     # Remove when aarch64-darwin asm support is upstream: https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/216
-    ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-asm";
+    ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-asm";
 
   outputs = [
     "out"
diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index 92806f98b041..c0f412da3128 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -171,9 +171,7 @@ stdenv.mkDerivation rec {
     CXXFLAGS = "-mfp16-format=ieee";
   };
 
-  # FIXME x86_64-darwin:
-  # https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1352768690
-  doCheck = with stdenv.hostPlatform; !(isi686 || isDarwin && isx86_64);
+  doCheck = with stdenv.hostPlatform; !isi686;
 
   disabledTests = lib.optionals stdenv.hostPlatform.isBigEndian [
     # https://github.com/libjxl/libjxl/issues/3629
diff --git a/pkgs/by-name/li/libmspub/package.nix b/pkgs/by-name/li/libmspub/package.nix
index cab88cdc233e..95a94751a567 100644
--- a/pkgs/by-name/li/libmspub/package.nix
+++ b/pkgs/by-name/li/libmspub/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = [ ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/li/liboil/package.nix b/pkgs/by-name/li/liboil/package.nix
index 62a9d328de65..a20cb91595c3 100644
--- a/pkgs/by-name/li/liboil/package.nix
+++ b/pkgs/by-name/li/liboil/package.nix
@@ -25,12 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  # fix "argb_paint_i386.c:53:Incorrect register `%rax' used with `l' suffix"
-  # errors
-  configureFlags = lib.optional (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-  ) "--build=x86_64";
-
   # fixes a cast in inline asm: easier than patching
   buildFlags = lib.optional stdenv.hostPlatform.isDarwin "CFLAGS=-fheinous-gnu-extensions";
 
diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index 91b60fc95f71..66a78b3d711c 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Tests segfault on aarch64-darwin: https://hydra.nixos.org/build/323410364
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   postFixup = lib.optionalString enablePython ''
     moveToOutput "lib/${python3.libPrefix}" "$py"
diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index 2981d4d41a20..a8102b2861d9 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -43,7 +43,7 @@ else
       runHook preBuild
 
       ${
-        if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+        if stdenv.hostPlatform.isDarwin then
           ''
             # We need the unwrapped binutils and clang:
             # We also want to build a fat library with x86_64, arm64, arm64e in there.
@@ -93,7 +93,7 @@ else
       install -vD "$libName" "$out/lib/$libName"
 
     ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # dylib will be rejected unless dylib rpath gets explicitly set
       install_name_tool \
         -change $libName $out/lib/$libName \
diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
index b4194ccb81c6..5699b77e4aab 100644
--- a/pkgs/by-name/li/lighthouse/package.nix
+++ b/pkgs/by-name/li/lighthouse/package.nix
@@ -320,7 +320,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=move_validators::test::two_validators_move_one_where_one_is_a_duplicate"
     "--skip=move_validators::test::two_validators_move_one_with_identical_password_files"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=subnet_service::tests::attestation_service::test_subscribe_same_subnet_several_slots_apart"
     "--skip=subnet_service::tests::sync_committee_service::same_subscription_with_lower_until_epoch"
     "--skip=subnet_service::tests::sync_committee_service::subscribe_and_unsubscribe"
diff --git a/pkgs/by-name/li/link-grammar/package.nix b/pkgs/by-name/li/link-grammar/package.nix
index ab5d87c6f85d..ba53637582ee 100644
--- a/pkgs/by-name/li/link-grammar/package.nix
+++ b/pkgs/by-name/li/link-grammar/package.nix
@@ -57,8 +57,7 @@ let
       export DYLD_LIBRARY_PATH=$(pwd)/link-grammar/.libs
     '';
 
-    # multi-dict test randomly fails on x86_64-darwin
-    doCheck = stdenv.hostPlatform.system != "x86_64-darwin";
+    doCheck = true;
 
     passthru.tests = {
       quick =
diff --git a/pkgs/by-name/lp/lp_solve/package.nix b/pkgs/by-name/lp/lp_solve/package.nix
index 4274eb570642..908e69dc2203 100644
--- a/pkgs/by-name/lp/lp_solve/package.nix
+++ b/pkgs/by-name/lp/lp_solve/package.nix
@@ -29,15 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
       cctools
       fixDarwinDylibNames
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.autoSignDarwinBinariesHook
     ];
 
   env = {
     NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
-  }
-  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) {
-    NIX_LDFLAGS = "-headerpad_max_install_names";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/lu/lucky-commit/package.nix b/pkgs/by-name/lu/lucky-commit/package.nix
index e18b7ed7de1e..46e497355367 100644
--- a/pkgs/by-name/lu/lucky-commit/package.nix
+++ b/pkgs/by-name/lu/lucky-commit/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-zuWPkaYltxOOLaR6NTVkf1WbKzUQByml45jNL+e5UJ0=";
 
   # LLVM Apple assembler rejects `:lo12:` combined with `@PAGEOFF`.
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace "$cargoDepsCopy"/*/sha1-asm-*/src/aarch64_apple.S \
       --replace-fail "#:lo12:.K0@PAGEOFF" ".K0@PAGEOFF" \
       --replace-fail "#:lo12:.K1@PAGEOFF" ".K1@PAGEOFF" \
diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
index ab8556ab79b5..ca1a04388ff1 100644
--- a/pkgs/by-name/ma/matrix-conduit/package.nix
+++ b/pkgs/by-name/ma/matrix-conduit/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitLab,
   pkg-config,
   sqlite,
-  stdenv,
   nixosTests,
   rocksdb,
   rust-jemalloc-sys,
@@ -45,8 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
-  # tests failed on x86_64-darwin with SIGILL: illegal instruction
-  doCheck = !(stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin);
+  doCheck = true;
 
   passthru.tests = {
     inherit (nixosTests) matrix-conduit;
diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
index fa63ec0295b2..269b632bce78 100644
--- a/pkgs/by-name/mc/mc/package.nix
+++ b/pkgs/by-name/mc/mc/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   # The preFixup hook rewrites the binary, which invaliates the code
   # signature. Add the fixup hook to sign the output.
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/mi/micropython/package.nix b/pkgs/by-name/mi/micropython/package.nix
index 38df77b5a981..8ffebb9b0fb6 100644
--- a/pkgs/by-name/mi/micropython/package.nix
+++ b/pkgs/by-name/mi/micropython/package.nix
@@ -119,9 +119,7 @@ stdenv.mkDerivation rec {
 
   skippedTests =
     " -e select_poll_fd"
-    +
-      lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
-        " -e ffi_callback -e float_parse -e float_parse_doubleproc -e 'thread/stress_*' -e select_poll_eintr"
+    + lib.optionalString stdenv.hostPlatform.isDarwin " -e ffi_callback -e float_parse -e float_parse_doubleproc -e 'thread/stress_*' -e select_poll_eintr"
     + lib.optionalString (
       stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64
     ) " -e float_parse";
diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index 0b15cbb7e591..495faa072e20 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -68,8 +68,7 @@ let
 
   metalSupport =
     assert accelIsValid;
-    (acceleration == "metal")
-    || (hostPlatform.isDarwin && hostPlatform.isAarch64 && (acceleration == null));
+    (acceleration == "metal") || (hostPlatform.isDarwin && (acceleration == null));
 
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -263,7 +262,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         mistral-rs.override { acceleration = "mkl"; }
       );
       withCuda = lib.optionalAttrs hostPlatform.isLinux (mistral-rs.override { acceleration = "cuda"; });
-      withMetal = lib.optionalAttrs (hostPlatform.isDarwin && hostPlatform.isAarch64) (
+      withMetal = lib.optionalAttrs hostPlatform.isDarwin (
         mistral-rs.override { acceleration = "metal"; }
       );
     };
diff --git a/pkgs/by-name/mk/mkp224o/package.nix b/pkgs/by-name/mk/mkp224o/package.nix
index 671917201b64..989065cf7d43 100644
--- a/pkgs/by-name/mk/mkp224o/package.nix
+++ b/pkgs/by-name/mk/mkp224o/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
           configureFlags = [ "--enable-donna-sse2" ];
         }
       ]
-      ++ lib.optionals (!stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      ++ lib.optionals stdenv.hostPlatform.isx86_64 [
         {
           suffix = "amd64-51-30k";
           configureFlags = [ "--enable-amd64-51-30k" ];
diff --git a/pkgs/by-name/mo/motion/package.nix b/pkgs/by-name/mo/motion/package.nix
index 83a86f860361..7b81bcdf3b83 100644
--- a/pkgs/by-name/mo/motion/package.nix
+++ b/pkgs/by-name/mo/motion/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "motion";
   };
 })
diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index 4606cf1318e1..631f5d34af98 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -23,13 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Requires nightly features
   env = {
     RUSTC_BOOTSTRAP = 1;
-    # Without -headerpad, the following error occurs on x86_64-darwin
-    # error: install_name_tool: changing install names or rpaths can't be redone for: ... because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
-    NIX_LDFLAGS = toString (
-      lib.optionals (with stdenv.hostPlatform; isDarwin && isx86_64) [
-        "-headerpad_max_install_names"
-      ]
-    );
   }
   // lib.optionalAttrs stdenv.hostPlatform.isLinux {
     # https://github.com/microsoft/edit/releases/tag/v2.0.0
diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 6db4f489064e..8507b5533795 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ hexdump ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/nd/ndcurves/package.nix b/pkgs/by-name/nd/ndcurves/package.nix
index 27f7cc704195..d4bb2d67e682 100644
--- a/pkgs/by-name/nd/ndcurves/package.nix
+++ b/pkgs/by-name/nd/ndcurves/package.nix
@@ -51,9 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional stdenv.hostPlatform.isAarch64 (
       lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'curves_tests|python-curves'"
-    )
-    ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) (
-      lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'test-so3-smooth'"
     );
 
   doCheck = true;
diff --git a/pkgs/by-name/ne/nest-cli/package.nix b/pkgs/by-name/ne/nest-cli/package.nix
index f6ec900387a2..9335ad849847 100644
--- a/pkgs/by-name/ne/nest-cli/package.nix
+++ b/pkgs/by-name/ne/nest-cli/package.nix
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
   nativeBuildInputs = [
     python3
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ clang_20 ]; # clang_21 breaks gyp builds
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ clang_20 ]; # clang_21 breaks gyp builds
 
   meta = {
     changelog = "https://github.com/nestjs/nest-cli/releases/tag/${finalAttrs.version}";
diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
index 2ccc7547b001..51b8f21a5af8 100644
--- a/pkgs/by-name/ni/nim-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-d:release"
   ];
 
-  preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace makefile \
       --replace "aarch64" "arm64"
   '';
diff --git a/pkgs/by-name/nl/nlojet/package.nix b/pkgs/by-name/nl/nlojet/package.nix
index 975fe5d33fc2..cece7a15604e 100644
--- a/pkgs/by-name/nl/nlojet/package.nix
+++ b/pkgs/by-name/nl/nlojet/package.nix
@@ -20,9 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.CXXFLAGS = "-std=c++11";
 
   # error: no member named 'finite' in the global namespace; did you mean simply 'finite'?
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "-Dfinite=isfinite";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Dfinite=isfinite";
 
   meta = {
     homepage = "http://www.desy.de/~znagy/Site/NLOJet++.html";
diff --git a/pkgs/by-name/ns/ns-3/package.nix b/pkgs/by-name/ns/ns-3/package.nix
index 175bb064996d..268a692197a9 100644
--- a/pkgs/by-name/ns/ns-3/package.nix
+++ b/pkgs/by-name/ns/ns-3/package.nix
@@ -169,7 +169,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken =
-      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
-      || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   };
 })
diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index 9c49e4b37a17..0b8922d2d240 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -99,7 +99,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       getchoo
     ];
     mainProgram = "ntp-ctl";
-    # note: Undefined symbols for architecture x86_64: "_ntp_adjtime"
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
diff --git a/pkgs/by-name/nu/nusmv/package.nix b/pkgs/by-name/nu/nusmv/package.nix
index 6d1866720adc..0133f667044d 100644
--- a/pkgs/by-name/nu/nusmv/package.nix
+++ b/pkgs/by-name/nu/nusmv/package.nix
@@ -9,24 +9,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "NuSMV";
   version = "2.7.0";
 
-  src =
-    with stdenv.hostPlatform;
-    fetchurl (
-      if isx86_64 && isLinux then
-        {
-          url = "https://nusmv.fbk.eu/distrib/${finalAttrs.version}/NuSMV-${finalAttrs.version}-linux64.tar.xz";
-          sha256 = "019d1pa5aw58n11is1024hs8d520b3pp2iyix78vp04yv7wd42l8";
-        }
-      else if isx86_64 && isDarwin then
-        {
-          url = "https://nusmv.fbk.eu/distrib/${finalAttrs.version}/NuSMV-${finalAttrs.version}-macos-universal.tar.xz";
-          sha256 = "098wllv4yx284qv9nsi8kd5pgh10cr1hig01a1p2rxgfmrki52wm";
-        }
-      else
-        throw "only linux and mac x86_64 are currently supported"
-    );
+  src = fetchurl {
+    url = "https://nusmv.fbk.eu/distrib/${finalAttrs.version}/NuSMV-${finalAttrs.version}-linux64.tar.xz";
+    sha256 = "019d1pa5aw58n11is1024hs8d520b3pp2iyix78vp04yv7wd42l8";
+  };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = [ autoPatchelfHook ];
 
   installPhase = ''
     install -m755 -D bin/NuSMV $out/bin/NuSMV
@@ -40,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://nusmv.fbk.eu/";
     maintainers = with lib.maintainers; [ mgttlinger ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [ "x86_64-linux" ];
     license = lib.licenses.lgpl21Plus;
   };
 })
diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
index 04ff98d32e7e..8b7e0b49aca3 100644
--- a/pkgs/by-name/oa/oama/package.nix
+++ b/pkgs/by-name/oa/oama/package.nix
@@ -42,10 +42,5 @@ lib.pipe raw-pkg [
   (overrideCabal overrides)
   # FIXME: eliminate all erroneous references on aarch64-darwin manually,
   # see https://github.com/NixOS/nixpkgs/issues/318013
-  (
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-      lib.id
-    else
-      justStaticExecutables
-  )
+  (if stdenv.hostPlatform.isDarwin then lib.id else justStaticExecutables)
 ]
diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index 4e33a807105f..292802a235e8 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -77,12 +77,6 @@ buildGoModule (finalAttrs: {
         "TestWebsocketAll"
         "TestWebsocketCaller"
         "TestDownloadOrder"
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-        # --- FAIL: TestTask_Cancel (0.01s)
-        # task_test.go:48: task is running
-        # task_test.go:61: task status not canceled: canceling
-        "TestTask_Cancel"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 00d900702312..662d9fc15fe2 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -6,7 +6,6 @@
   copyDesktopItems,
   makeWrapper,
   makeDesktopItem,
-  xcbuild,
   electron_41,
   nodejs_22,
   nix-update-script,
@@ -35,9 +34,6 @@ buildNpmPackage (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    xcbuild
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
diff --git a/pkgs/by-name/or/oracle-instantclient/package.nix b/pkgs/by-name/or/oracle-instantclient/package.nix
index 9d1d30d9d04e..44a34cafe290 100644
--- a/pkgs/by-name/or/oracle-instantclient/package.nix
+++ b/pkgs/by-name/or/oracle-instantclient/package.nix
@@ -124,7 +124,7 @@ let
     (fetcher (srcFilename component arch version rels.${component} or "") hashes.${component} or "")
   ) components;
 
-  isDarwinAarch64 = stdenv.hostPlatform.system == "aarch64-darwin";
+  inherit (stdenv.hostPlatform) isDarwin;
 
   pname = "oracle-instantclient";
   extLib = stdenv.hostPlatform.extensions.sharedLibrary;
@@ -140,7 +140,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     makeWrapper
-    (if isDarwinAarch64 then _7zz else unzip)
+    (if isDarwin then _7zz else unzip)
   ]
   ++ optional stdenv.hostPlatform.isLinux autoPatchelfHook
   ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
@@ -151,7 +151,7 @@ stdenv.mkDerivation {
     "lib"
   ];
 
-  unpackCmd = if isDarwinAarch64 then "7zz x $curSrc -aoa -oinstantclient" else "unzip $curSrc";
+  unpackCmd = if isDarwin then "7zz x $curSrc -aoa -oinstantclient" else "unzip $curSrc";
 
   installPhase = ''
     mkdir -p "$out/"{bin,include,lib,"share/java","share/${pname}-${version}/demo/"} $lib/lib
diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index de84f842a94d..12f3974d486d 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -40,11 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/fWXR9LuINXwVMXCAGVm4H6I+Lut1u43rz+xmV+5cVs=";
   };
 
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    # This benchmark times out on Hydra.nixos.org
-    sed -i '/memcpy_speed/d' testsuite/meson.build
-  '';
-
   mesonFlags = lib.mapAttrsToList lib.mesonEnable {
     examples = false;
     benchmarks = false;
diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
index fa41728b16c0..a3165944a7c1 100644
--- a/pkgs/by-name/pa/papilo/package.nix
+++ b/pkgs/by-name/pa/papilo/package.nix
@@ -19,20 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # skip SEGFAULT tests
-  postPatch =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace test/CMakeLists.txt \
-        --replace-fail '"matrix-buffer"' "" \
-        --replace-fail '"vector-comparisons"' "" \
-        --replace-fail '"matrix-comparisons"' "" \
-        --replace-fail '"presolve-activity-is-updated-correctly-huge-values"' "" \
-        --replace-fail '"problem-comparisons"' "" \
-        --replace-fail "Boost_IOSTREAMS_FOUND" "FALSE"
-    ''
-    + (lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      substituteInPlace test/CMakeLists.txt \
-        --replace-fail '"happy-path-replace-variable"' ""
-    '');
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail '"matrix-buffer"' "" \
+      --replace-fail '"vector-comparisons"' "" \
+      --replace-fail '"matrix-comparisons"' "" \
+      --replace-fail '"presolve-activity-is-updated-correctly-huge-values"' "" \
+      --replace-fail '"problem-comparisons"' "" \
+      --replace-fail "Boost_IOSTREAMS_FOUND" "FALSE"
+  '';
 
   nativeBuildInputs = [ cmake ];
 
diff --git a/pkgs/by-name/pc/pc-ble-driver/package.nix b/pkgs/by-name/pc/pc-ble-driver/package.nix
index f2b4ff953fc0..35775286d68d 100644
--- a/pkgs/by-name/pc/pc-ble-driver/package.nix
+++ b/pkgs/by-name/pc/pc-ble-driver/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DNRF_BLE_DRIVER_VERSION=${version}"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DARCH=arm64"
   ];
 
diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 8e5695933802..ea70380881f6 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -61,11 +61,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildPhase =
     let
-      specFile =
-        if stdenv.hostPlatform.isDarwin then
-          if stdenv.hostPlatform.isAarch64 then "build-on-mac" else "build-on-mac-intel-only"
-        else
-          "build-on-linux";
+      specFile = if stdenv.hostPlatform.isDarwin then "build-on-mac" else "build-on-linux";
     in
     ''
       runHook preBuild
diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index f358173398ce..1e6b0ef18495 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -119,7 +119,7 @@ buildPythonApplication rec {
     wsproto
     zeroconf
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     chardet
   ];
 
diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 1c055472dc53..b5f15ebc18e7 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -113,13 +113,13 @@ buildPythonPackage rec {
     ''
       export HOME=$TMPDIR
     ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
       export no_proxy='*';
     ''
   );
 
-  postCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  postCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     unset no_proxy
   '';
 
diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
index 8822bc7a76f9..c4df31937611 100644
--- a/pkgs/by-name/pr/presenterm/package.nix
+++ b/pkgs/by-name/pr/presenterm/package.nix
@@ -4,13 +4,9 @@
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
-  lld,
   versionCheckHook,
   nix-update-script,
 }:
-let
-  inherit (stdenv.hostPlatform) isDarwin isx86_64;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "presenterm";
   version = "0.16.1";
@@ -22,20 +18,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-mIJktrgBweaaLD2YaRcs0vP5hKRy/kMN/HEnwO323DA=";
   };
 
-  nativeBuildInputs =
-    lib.optionals isDarwin [
-      makeBinaryWrapper
-    ]
-    ++ lib.optionals (isDarwin && isx86_64) [
-      lld
-    ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
+  ];
 
   cargoHash = "sha256-OlZXf8Wg32mXGDGbavLVf1ELoqqSmc8z9DNpvGOfAJ8=";
 
-  env = lib.optionalAttrs (isDarwin && isx86_64) {
-    NIX_CFLAGS_LINK = "-fuse-ld=lld";
-  };
-
   checkFlags = [
     # failed to load .tmpEeeeaQ: No such file or directory (os error 2)
     "--skip=external_snippet"
diff --git a/pkgs/by-name/qr/qrupdate/package.nix b/pkgs/by-name/qr/qrupdate/package.nix
index ef293c9ba37c..330dbbbe6df2 100644
--- a/pkgs/by-name/qr/qrupdate/package.nix
+++ b/pkgs/by-name/qr/qrupdate/package.nix
@@ -70,15 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     ctestCheckHook
   ];
 
-  disabledTests =
-    lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
-      # https://github.com/mpimd-csc/qrupdate-ng/issues/7
-      "test_tchshx"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin) [
-      # https://github.com/mpimd-csc/qrupdate-ng/issues/4
-      "test_tch1dn"
-    ];
+  disabledTests = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    # https://github.com/mpimd-csc/qrupdate-ng/issues/7
+    "test_tchshx"
+  ];
 
   meta = {
     description = "Library for fast updating of qr and cholesky decompositions";
diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index bfe1e64d7cf4..600268b69e99 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -30,14 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     # remove feature that requires libgit2 and is only used to print a version string
     substituteInPlace Cargo.toml --replace-fail '"git_version",' ""
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    # Darwin uses `llvm-strip`, which results in link errors when using `-x` to strip the asm library
-    # and linking it with cctools ld64.
-    substituteInPlace build.rs --replace-fail '.arg("-x")' '.arg("-S")'
-
-    # Thin LTO doesn’t appear to work with Rust 1.79. rav1e fail to build when building fern.
-    substituteInPlace Cargo.toml --replace-fail 'lto = "thin"' 'lto = "fat"'
   '';
 
   checkType = "debug";
diff --git a/pkgs/by-name/re/reattach-to-user-namespace/package.nix b/pkgs/by-name/re/reattach-to-user-namespace/package.nix
index 9e5d6419fd9b..0052507605f5 100644
--- a/pkgs/by-name/re/reattach-to-user-namespace/package.nix
+++ b/pkgs/by-name/re/reattach-to-user-namespace/package.nix
@@ -16,9 +16,7 @@ stdenv.mkDerivation rec {
   };
 
   buildFlags =
-    if stdenv.hostPlatform.system == "x86_64-darwin" then
-      [ "ARCHES=x86_64" ]
-    else if stdenv.hostPlatform.system == "aarch64-darwin" then
+    if stdenv.hostPlatform.isDarwin then
       [ "ARCHES=arm64" ]
     else
       throw "reattach-to-user-namespace isn't being built for ${stdenv.hostPlatform.system} yet.";
diff --git a/pkgs/by-name/re/renameutils/package.nix b/pkgs/by-name/re/renameutils/package.nix
index 21c8679f3c1e..8199c7d8921e 100644
--- a/pkgs/by-name/re/renameutils/package.nix
+++ b/pkgs/by-name/re/renameutils/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ readline ];
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     export ac_cv_func_lstat64=no
   '';
 
diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index d5768270efbd..858dad309e85 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -31,9 +31,7 @@ stdenv.mkDerivation {
     ./rename_format_to_run-clang-format.patch
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "-U__ARM_NEON__";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-U__ARM_NEON__";
 
   passthru.updateScript = unstableGitUpdater {
     tagPrefix = "v";
diff --git a/pkgs/by-name/ro/rotonda/package.nix b/pkgs/by-name/ro/rotonda/package.nix
index 31f31285c994..7a8011b783d8 100644
--- a/pkgs/by-name/ro/rotonda/package.nix
+++ b/pkgs/by-name/ro/rotonda/package.nix
@@ -26,17 +26,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=http_api_responses_multiple_gets"
     "--skip=representation::genoutput_json"
   ]
-  ++
-    lib.optionals
-      (stdenv.hostPlatform.system == "aarch64-darwin" || stdenv.hostPlatform.system == "x86_64-darwin")
-      [
-        # Attempted to create a NULL object.
-        "--skip=manager::tests::added_target_should_be_spawned"
-        # Lazy instance has previously been poisoned
-        "--skip=manager::tests::modified_settings_are_correctly_announced"
-        "--skip=manager::tests::removed_target_should_be_terminated"
-        "--skip=manager::tests::unused_unit_should_not_be_spawned"
-      ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Attempted to create a NULL object.
+    "--skip=manager::tests::added_target_should_be_spawned"
+    # Lazy instance has previously been poisoned
+    "--skip=manager::tests::modified_settings_are_correctly_announced"
+    "--skip=manager::tests::removed_target_should_be_terminated"
+    "--skip=manager::tests::unused_unit_should_not_be_spawned"
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/rs/rs-reticulum/package.nix b/pkgs/by-name/rs/rs-reticulum/package.nix
index e9e14973a2a7..7b422895e0e5 100644
--- a/pkgs/by-name/rs/rs-reticulum/package.nix
+++ b/pkgs/by-name/rs/rs-reticulum/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  checkFlags = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Broken since 0.9.4
     "--skip=actor::tests::test_rate_tracking"
   ];
diff --git a/pkgs/by-name/sa/sacrifice/package.nix b/pkgs/by-name/sa/sacrifice/package.nix
index 62353e481ea7..08284533a678 100644
--- a/pkgs/by-name/sa/sacrifice/package.nix
+++ b/pkgs/by-name/sa/sacrifice/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ veprbl ];
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/sa/sagittarius-scheme/package.nix b/pkgs/by-name/sa/sagittarius-scheme/package.nix
index 97541be796a3..c85fff946e19 100644
--- a/pkgs/by-name/sa/sagittarius-scheme/package.nix
+++ b/pkgs/by-name/sa/sagittarius-scheme/package.nix
@@ -57,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals stdenv.hostPlatform.isDarwin [
       "-Wno-error=int-conversion"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      # error: '__builtin_ia32_aeskeygenassist128' needs target feature aes
-      "-maes"
-    ]
   );
 
   meta = {
diff --git a/pkgs/by-name/sd/sdl12-compat/package.nix b/pkgs/by-name/sd/sdl12-compat/package.nix
index 636e2641ca83..94f3a663afee 100644
--- a/pkgs/by-name/sd/sdl12-compat/package.nix
+++ b/pkgs/by-name/sd/sdl12-compat/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/sh/shaderc/package.nix b/pkgs/by-name/sh/shaderc/package.nix
index 97e1f69018bf..63fcc8f11e88 100644
--- a/pkgs/by-name/sh/shaderc/package.nix
+++ b/pkgs/by-name/sh/shaderc/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index 7981bc0ee861..e2723d561001 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     luaEnv = luajit.withPackages (ps: lib.attrVals finalAttrs.finalPackage.passthru.luaPackages ps);
 
     # Copied from Makefile.am
-    tests.test = lib.optionalAttrs (!(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) (
+    tests.test = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) (
       runCommand "${finalAttrs.pname}-test"
         {
           nativeBuildInputs = [
diff --git a/pkgs/by-name/so/soupault/package.nix b/pkgs/by-name/so/soupault/package.nix
index 5e45df5959d4..e2d94d4da34e 100644
--- a/pkgs/by-name/so/soupault/package.nix
+++ b/pkgs/by-name/so/soupault/package.nix
@@ -27,7 +27,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   nativeBuildInputs = [
     removeReferencesTo
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.sigtool
   ];
 
diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index c911edb8e3e8..36b30e100448 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -25,7 +25,7 @@
   vulkan-loader,
   spirv-tools,
 
-  metalSupport ? (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
+  metalSupport ? stdenv.hostPlatform.isDarwin,
   darwin,
   apple-sdk,
 }:
diff --git a/pkgs/by-name/st/starboard/package.nix b/pkgs/by-name/st/starboard/package.nix
index f1c13405c302..16ee6a780f1c 100644
--- a/pkgs/by-name/st/starboard/package.nix
+++ b/pkgs/by-name/st/starboard/package.nix
@@ -50,10 +50,6 @@ buildGoModule (finalAttrs: {
   preCheck = ''
     # Remove test that requires networking
     rm pkg/plugin/aqua/client/client_integration_test.go
-    ${lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      # Remove "[It] should make a request to fetch registries" test that fails on x86_64-darwin
-      rm pkg/plugin/aqua/client/client_test.go
-    ''}
 
     # Feed in all but the integration tests for testing
     # This is because subPackages above limits what is built to just what we
diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index ba85e7d5d6fd..5703d6fa87cc 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     writableTmpDirAsHomeHook
   ];
 
diff --git a/pkgs/by-name/st/stockfish/package.nix b/pkgs/by-name/st/stockfish/package.nix
index 824e83bd8150..621e66abec94 100644
--- a/pkgs/by-name/st/stockfish/package.nix
+++ b/pkgs/by-name/st/stockfish/package.nix
@@ -12,13 +12,9 @@
 }:
 
 let
-  # The x86-64-modern may need to be refined further in the future
-  # but stdenv.hostPlatform CPU flags do not currently work on Darwin
-  # https://discourse.nixos.org/t/darwin-system-and-stdenv-hostplatform-features/9745
-  archDarwin = if stdenv.hostPlatform.isx86_64 then "x86-64-modern" else "apple-silicon";
   arch =
     if stdenv.hostPlatform.isDarwin then
-      archDarwin
+      "apple-silicon"
     else if stdenv.hostPlatform.isx86_64 then
       "x86-64"
     else if stdenv.hostPlatform.isi686 then
diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
index 68ccef88b2c3..79c8ad5b3ccc 100644
--- a/pkgs/by-name/st/stoolap/package.nix
+++ b/pkgs/by-name/st/stoolap/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # On aarch64-darwin, dev target needs to set panic strategy to abort
   # However this must be set while the flag `-Zpanic_abort_tests` is also set,
   # which could only be done in Rust nightly toolchain.
-  doCheck = !(with stdenv.hostPlatform; isDarwin && isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
     description = "Modern Embedded SQL Database written in Rust";
diff --git a/pkgs/by-name/sv/svix-server/package.nix b/pkgs/by-name/sv/svix-server/package.nix
index e2c67a77aab1..177fe74ffb25 100644
--- a/pkgs/by-name/sv/svix-server/package.nix
+++ b/pkgs/by-name/sv/svix-server/package.nix
@@ -5,7 +5,6 @@
   pkg-config,
   openssl,
   protobuf,
-  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -48,6 +47,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/svix/svix-webhooks/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ techknowlogick ];
-    broken = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin; # aws-lc-sys currently broken on darwin x86_64
   };
 })
diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index 3223a7bffd2d..04c228b2f46f 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -153,7 +153,5 @@ stdenv.mkDerivation (finalAttrs: {
       lib.sourceTypes.binaryNativeCode
     ];
     platforms = lib.attrNames finalAttrs.passthru.srcMetadataByPlatform;
-    # Fails with: `java.nio.file.NoSuchFileException: ../swt.jar`
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
diff --git a/pkgs/by-name/ta/tab-rs/package.nix b/pkgs/by-name/ta/tab-rs/package.nix
index e6e612ac501a..8b87ab0abe03 100644
--- a/pkgs/by-name/ta/tab-rs/package.nix
+++ b/pkgs/by-name/ta/tab-rs/package.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "tab";
-    broken = (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64); # Added 2023-11-13
+    broken = stdenv.hostPlatform.isDarwin; # Added 2023-11-13
   };
 })
diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 6ae1b447c375..3769773a906b 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -20,7 +20,7 @@
 
   cudaSupport ? config.cudaSupport,
   rocmSupport ? config.rocmSupport,
-  metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
+  metalSupport ? stdenv.hostPlatform.isDarwin,
   # one of [ null "cpu" "rocm" "cuda" "metal" ];
   acceleration ? null,
 }:
@@ -56,7 +56,7 @@ let
   # If user did not not override the acceleration attribute, then try to use one of
   # - nixpkgs.config.cudaSupport
   # - nixpkgs.config.rocmSupport
-  # - metal if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
+  # - metal if stdenv.hostPlatform.isDarwin
   # !! warn if multiple acceleration methods are enabled and default to the first one in the list
   featureDevice =
     if (isNull acceleration) then
@@ -70,11 +70,11 @@ let
       "building tabby with `${api}` is only supported on linux; falling back to cpu"
       stdenv.hostPlatform.isLinux
     );
-  warnIfNotDarwinAarch64 =
+  warnIfNotDarwin =
     api:
-    (lib.warnIfNot (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
+    (lib.warnIfNot stdenv.hostPlatform.isDarwin
       "building tabby with `${api}` is only supported on Darwin-aarch64; falling back to cpu"
-      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
+      stdenv.hostPlatform.isDarwin
     );
 
   validAccel = lib.assertOneOf "tabby.featureDevice" featureDevice [
@@ -88,7 +88,7 @@ let
   #  The would result in a startup failure of the service module.
   enableRocm = validAccel && (featureDevice == "rocm") && (warnIfNotLinux "rocm");
   enableCuda = validAccel && (featureDevice == "cuda") && (warnIfNotLinux "cuda");
-  enableMetal = validAccel && (featureDevice == "metal") && (warnIfNotDarwinAarch64 "metal");
+  enableMetal = validAccel && (featureDevice == "metal") && (warnIfNotDarwin "metal");
 
   # We have to use override here because tabby doesn't actually tell llama-cpp
   # to use a specific device type as it is relying on llama-cpp only being
diff --git a/pkgs/by-name/ta/tachyon/package.nix b/pkgs/by-name/ta/tachyon/package.nix
index f18bf083cd27..0c63f6bc2b08 100644
--- a/pkgs/by-name/ta/tachyon/package.nix
+++ b/pkgs/by-name/ta/tachyon/package.nix
@@ -50,8 +50,6 @@ stdenv.mkDerivation rec {
       "linux-arm"
     else if stdenv.hostPlatform.system == "aarch64-darwin" then
       "macosx"
-    else if stdenv.hostPlatform.system == "x86_64-darwin" then
-      "macosx-x86-64-thr"
     else if stdenv.hostPlatform.system == "i686-cygwin" then
       "win32"
     else if stdenv.hostPlatform.system == "x86_64-freebsd" then
diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
index 427ea07cd324..49c71fef3bcc 100644
--- a/pkgs/by-name/td/tdlib/package.nix
+++ b/pkgs/by-name/td/tdlib/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
       --replace '\$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
       --replace '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
   ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i "/vptr/d" test/CMakeLists.txt
   '';
 
diff --git a/pkgs/by-name/te/telepathy-mission-control/package.nix b/pkgs/by-name/te/telepathy-mission-control/package.nix
index 61dce816b613..e7f16df4218e 100644
--- a/pkgs/by-name/te/telepathy-mission-control/package.nix
+++ b/pkgs/by-name/te/telepathy-mission-control/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     makeWrapper
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     autoreconfHook
     gtk-doc
   ];
@@ -61,7 +61,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Only;
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
index 9427244084f5..989e9743dec5 100644
--- a/pkgs/by-name/te/temporal-cli/package.nix
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -36,8 +36,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/temporalio/cli/internal/temporalcli.Version=${finalAttrs.version}"
   ];
 
-  # Tests fail with x86 on macOS Rosetta 2
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  doCheck = true;
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
diff --git a/pkgs/by-name/te/texture-synthesis/package.nix b/pkgs/by-name/te/texture-synthesis/package.nix
index 184ff05330be..4595ccc02c42 100644
--- a/pkgs/by-name/te/texture-synthesis/package.nix
+++ b/pkgs/by-name/te/texture-synthesis/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # tests fail for unknown reasons on aarch64-darwin
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
     description = "Example-based texture synthesis written in Rust";
diff --git a/pkgs/by-name/ti/tinycc/package.nix b/pkgs/by-name/ti/tinycc/package.nix
index 0c90fa703339..6bdc2846971e 100644
--- a/pkgs/by-name/ti/tinycc/package.nix
+++ b/pkgs/by-name/ti/tinycc/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     # build cross compilers
     "--enable-cross"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # The bounds checker has an unresolved arm64 atomic helper on Darwin.
     "--config-bcheck=no"
   ]
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # TCC cannot cross-compile x86 long double constants from aarch64-darwin.
     makeFlagsArray+=("TCC_X=i386-win32 x86_64-win32 arm arm64 arm-wince c67 riscv64 arm64-osx")
   '';
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 609f8fdc3236..1ff12d55301a 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -128,7 +128,7 @@ buildGoModule (finalAttrs: {
     openocd
     binaryen
   ]
-  ++ lib.optionals (!(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) [ gdb ];
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ gdb ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/to/tootik/package.nix b/pkgs/by-name/to/tootik/package.nix
index e69a2aba90fc..208be65a835f 100644
--- a/pkgs/by-name/to/tootik/package.nix
+++ b/pkgs/by-name/to/tootik/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
 
   tags = [ "fts5" ];
 
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
diff --git a/pkgs/by-name/ub/ubus/package.nix b/pkgs/by-name/ub/ubus/package.nix
index d64e5688da27..f45f84cbe192 100644
--- a/pkgs/by-name/ub/ubus/package.nix
+++ b/pkgs/by-name/ub/ubus/package.nix
@@ -24,12 +24,6 @@ stdenv.mkDerivation {
   ];
   nativeBuildInputs = [ cmake ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      "-Wno-error=gnu-folding-constant"
-    ]
-  );
-
   meta = {
     description = "OpenWrt system message/RPC bus";
     homepage = "https://git.openwrt.org/?p=project/ubus.git;a=summary";
diff --git a/pkgs/by-name/um/umurmur/package.nix b/pkgs/by-name/um/umurmur/package.nix
index dc5a88d2bfbc..5d01356b1d6c 100644
--- a/pkgs/by-name/um/umurmur/package.nix
+++ b/pkgs/by-name/um/umurmur/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/umurmur/umurmur";
     platforms = lib.platforms.all;
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
     mainProgram = "umurmurd";
   };
diff --git a/pkgs/by-name/un/unicorn/package.nix b/pkgs/by-name/un/unicorn/package.nix
index 156ca182d110..e712b88e9da2 100644
--- a/pkgs/by-name/un/unicorn/package.nix
+++ b/pkgs/by-name/un/unicorn/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-latomic";
   };
 
-  cmakeFlags = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Some x86 tests are interrupted by signal 10
     "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;test_x86"
   ];
diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
index 1fadf2cd4bba..3949a23120ce 100644
--- a/pkgs/by-name/un/universal-android-debloater/package.nix
+++ b/pkgs/by-name/un/universal-android-debloater/package.nix
@@ -81,7 +81,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "uad-ng";
     maintainers = with lib.maintainers; [ lavafroth ];
-    broken = with stdenv.hostPlatform; isDarwin && isx86_64;
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/by-name/uw/uwsgi/package.nix b/pkgs/by-name/uw/uwsgi/package.nix
index 874fb024edc2..5b451df11071 100644
--- a/pkgs/by-name/uw/uwsgi/package.nix
+++ b/pkgs/by-name/uw/uwsgi/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     libxcrypt
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     expat
     zlib
   ]
diff --git a/pkgs/by-name/vl/vlc-bin/package.nix b/pkgs/by-name/vl/vlc-bin/package.nix
index 5aaf24f97a70..fe344eb98658 100644
--- a/pkgs/by-name/vl/vlc-bin/package.nix
+++ b/pkgs/by-name/vl/vlc-bin/package.nix
@@ -4,18 +4,11 @@
   makeWrapper,
   stdenv,
   undmg,
-  variant ?
-    if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) then
-      "arm64"
-    else if (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) then
-      "intel64"
-    else
-      "universal", # not reachable by normal means
+  variant ? if stdenv.hostPlatform.isDarwin then "arm64" else "universal", # not reachable by normal means
 }:
 
 assert builtins.elem variant [
   "arm64"
-  "intel64"
   "universal"
 ];
 stdenv.mkDerivation (finalAttrs: {
@@ -27,7 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash =
       {
         "arm64" = "sha256-/G+sCNh/U4UX1ErKDF56JEtnyMTLWJv0eDY6cxX9Xg0=";
-        "intel64" = "sha256-7AFTDOadhJ3QV/uoh25orDm/J53CjeTpwE5K7BH8mNs=";
         "universal" = "sha256-Vu5lfDqvXHG0q31uT0p39uylRjPgv0KpO4EW6x0fbsk=";
       }
       .${variant};
@@ -57,14 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     mainProgram = "vlc";
     maintainers = with lib.maintainers; [ pcasaretto ];
-    platforms = lib.systems.inspect.patternLogicalAnd (lib.systems.inspect.patterns.isDarwin) (
-      {
-        "arm64" = lib.systems.inspect.patterns.isAarch64;
-        "intel64" = lib.systems.inspect.patterns.isx86_64;
-        "universal" = lib.systems.inspect.patterns.isDarwin;
-      }
-      .${variant}
-    );
+    platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/vo/volantes-cursors/package.nix b/pkgs/by-name/vo/volantes-cursors/package.nix
index 85fc0f90678a..9f2b1f6af4c0 100644
--- a/pkgs/by-name/vo/volantes-cursors/package.nix
+++ b/pkgs/by-name/vo/volantes-cursors/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ jordanisaacs ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64; # build timeout
+    broken = stdenv.hostPlatform.isDarwin; # build timeout
   };
 }
diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index 9f1b9afa5ad1..2498f4917b45 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -14,8 +14,7 @@
   libffi,
   libxml2,
   fixDarwinDylibNames,
-  withLLVM ?
-    stdenv.hostPlatform.isLinux || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64),
+  withLLVM ? stdenv.hostPlatform.isLinux,
   withV8 ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64),
 }:
 
@@ -38,7 +37,7 @@ let
           "v8-linux-musl.tar.xz"
         else if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then
           "v8-linux-amd64.tar.xz"
-        else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+        else if stdenv.hostPlatform.isDarwin then
           "v8-darwin-aarch64.tar.xz"
         else
           throw "withV8 = true is not supported on ${stdenv.hostPlatform.system}";
diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 7cbf4689cb10..02724f0ac7ec 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -13,7 +13,7 @@
   makeWrapper,
   nix-update-script,
 
-  metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
+  metalSupport ? stdenv.hostPlatform.isDarwin,
   coreMLSupport ? stdenv.hostPlatform.isDarwin && true,
 
   config,
diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index 9f291b5d9a95..111e5712798d 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ pluiedev ];
     inherit (cc65.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index b70955b2f10d..d6b735c934a7 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -110,9 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # As seen in the official build script ($src/build.sh)
     "--disable-cocoa"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "--enable-hvf"
   ];
 
   buildFlags = [ "qemu-system-i386" ];
@@ -153,14 +150,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace ./build.ninja --replace /usr/bin/env $(which env)
   '';
 
-  postBuild =
-    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      # Needed for HVF acceleration
-      codesign --entitlements $src/accel/hvf/entitlements.plist -f -s - qemu-system-i386-unsigned
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mv qemu-system-i386-unsigned qemu-system-i386
-    '';
+  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mv qemu-system-i386-unsigned qemu-system-i386
+  '';
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/xp/xplr/package.nix b/pkgs/by-name/xp/xplr/package.nix
index e856d982e1bc..446284c54ee3 100644
--- a/pkgs/by-name/xp/xplr/package.nix
+++ b/pkgs/by-name/xp/xplr/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
 }:
@@ -17,11 +16,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-3Bfpy8xqSHK5RUwXdFRbjs6/GDWT7c5k7MYbqEiROkM=";
 
-  # fixes `thread 'main' panicked at 'cannot find strip'` on x86_64-darwin
-  env = lib.optionalAttrs (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin) {
-    TARGET_STRIP = "${stdenv.cc.targetPrefix}strip";
-  };
-
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
     rm .cargo/config.toml
diff --git a/pkgs/by-name/ya/yaneuraou/package.nix b/pkgs/by-name/ya/yaneuraou/package.nix
index 644b503fad90..81853d89301e 100644
--- a/pkgs/by-name/ya/yaneuraou/package.nix
+++ b/pkgs/by-name/ya/yaneuraou/package.nix
@@ -7,12 +7,7 @@
   targetLabel ?
     with stdenv.hostPlatform;
     if isDarwin then
-      if isAarch64 then
-        "APPLEM1"
-      else if avx2Support then
-        "APPLEAVX2"
-      else
-        "APPLESSE42"
+      "APPLEM1"
     else if isx86_64 then
       if avx512Support then
         "AVX512"
diff --git a/pkgs/by-name/zb/zbctl/package.nix b/pkgs/by-name/zb/zbctl/package.nix
index e2c1feee05b3..f95d874a6b00 100644
--- a/pkgs/by-name/zb/zbctl/package.nix
+++ b/pkgs/by-name/zb/zbctl/package.nix
@@ -9,12 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "8.4.19";
 
   src =
-    if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then
-      fetchurl {
-        url = "https://github.com/camunda/zeebe/releases/download/${finalAttrs.version}/zbctl.darwin";
-        hash = "sha256-RuZX9TWuXBxxegLw0La0l9/6zh96V/2trJvZUoCvTKk=";
-      }
-    else if stdenvNoCC.hostPlatform.system == "x86_64-linux" then
+    if stdenvNoCC.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/camunda/zeebe/releases/download/${finalAttrs.version}/zbctl";
         hash = "sha256-NTJqmcOzpOzHjrtOHBU2J3u0f7sESBeZMbb8kx3zR38=";
diff --git a/pkgs/by-name/zc/zcash/package.nix b/pkgs/by-name/zc/zcash/package.nix
index f62290dfe9c0..178a2ab0941c 100644
--- a/pkgs/by-name/zc/zcash/package.nix
+++ b/pkgs/by-name/zc/zcash/package.nix
@@ -114,6 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
 
     # https://github.com/zcash/zcash/issues/4405
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/development/compilers/chicken/4/chicken.nix b/pkgs/development/compilers/chicken/4/chicken.nix
index fa96639f85db..62fe8920c7bc 100644
--- a/pkgs/development/compilers/chicken/4/chicken.nix
+++ b/pkgs/development/compilers/chicken/4/chicken.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     makeWrapper
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
index 6c6f6c867ca5..72f0637083f3 100644
--- a/pkgs/development/compilers/chicken/common/chicken.nix
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
   ];
 
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index a78b290c953d..60eea4f51325 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -52,9 +52,7 @@
   buildPackages,
   pkgsBuildTarget,
   libxcrypt,
-  disableGdbPlugin ?
-    !enablePlugin
-    || (stdenv.targetPlatform.isAvr && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
+  disableGdbPlugin ? !enablePlugin || (stdenv.targetPlatform.isAvr && stdenv.hostPlatform.isDarwin),
   nukeReferences,
   callPackage,
   majorMinorVersion,
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index d3049455a1d6..56d0dfda9c8c 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -791,7 +791,7 @@ stdenv.mkDerivation (
       # Tool used to update GHC's settings file in postInstall
       bootPkgs.ghc-settings-edit
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       autoSignDarwinBinariesHook
     ]
     ++ lib.optionals enableDocs [
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index ad691d9f5247..8ac5c6ecb01e 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -579,7 +579,7 @@ stdenv.mkDerivation (
       bootPkgs.hscolour
       bootPkgs.ghc-settings-edit
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       autoSignDarwinBinariesHook
     ]
     ++ lib.optionals enableDocs [
diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 5b2f3358c7b9..b7f359d9cbec 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -54,12 +54,6 @@ let
     # Test requires network access
     "Sockets"
     "Distributed"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Test Failed at $out/share/julia/stdlib/v1.8/LinearAlgebra/test/blas.jl:702
-    "LinearAlgebra/blas"
-    # Test Failed at $out/share/julia/test/misc.jl:724
-    "misc"
   ];
 in
 stdenv.mkDerivation {
diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
index 379d6129c55d..5b01d37dee17 100644
--- a/pkgs/development/compilers/mono/generic.nix
+++ b/pkgs/development/compilers/mono/generic.nix
@@ -103,11 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Per nixpkgs#151720 the build failures for aarch64-darwin are fixed since 6.12.0.129.
     # Cross build is broken due to attempt to execute cert-sync built for the host.
     broken =
-      (
-        stdenv.hostPlatform.isDarwin
-        && stdenv.hostPlatform.isAarch64
-        && lib.versionOlder finalAttrs.version "6.12.0.129"
-      )
+      (stdenv.hostPlatform.isDarwin && lib.versionOlder finalAttrs.version "6.12.0.129")
       || !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
     homepage =
       if lib.versionOlder finalAttrs.version "6.14.0" then
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index da3136eb456a..ccb158f74fea 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -143,11 +143,7 @@ stdenv.mkDerivation (
     # does not exist. So, disable these configure flags on `aarch64-darwin`.
     # See #144785 for details.
     configurePlatforms =
-      lib.optionals
-        (
-          lib.versionAtLeast version "4.08"
-          && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
-        )
+      lib.optionals (lib.versionAtLeast version "4.08" && !stdenv.hostPlatform.isDarwin)
         [
           "host"
           "target"
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a2cfbe1b4a9f..9bfca82c9eee 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -268,10 +268,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optionals stdenv.targetPlatform.rust.isNoStdTarget [
       "--disable-docs"
     ]
-    ++ optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      # https://github.com/rust-lang/rust/issues/92173
-      "--set=rust.jemalloc"
-    ]
     ++ optionals (useLLVM && !stdenv.targetPlatform.isFreeBSD) [
       # https://github.com/NixOS/nixpkgs/issues/311930
       "--llvm-libunwind=${if withBundledLLVM then "in-tree" else "system"}"
@@ -355,11 +351,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace compiler/rustc_codegen_ssa/src/back/link.rs \
       --replace-fail "/usr/bin/strip" "${lib.getExe' llvmShared "llvm-strip"}"
   ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    # See https://github.com/jemalloc/jemalloc/issues/1997
-    # Using a value of 48 should work on both emulated and native x86_64-darwin.
-    export JEMALLOC_SYS_WITH_LG_VADDR=48
-  ''
   + lib.optionalString (!(finalAttrs.src.passthru.isReleaseTarball or false)) ''
     mkdir .cargo
     cat > .cargo/config.toml <<\EOF
diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 3f1eea139f66..b38d56a691dd 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -256,11 +256,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Fails to find `O_LARGEFILE` otherwise.
   env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
 
-  # Set minimum macOS version to 10.12 for x86_64-darwin to support clock_gettime()
-  env.SBCL_MACOSX_VERSION_MIN = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-  ) "10.12";
-
   buildPhase = ''
     runHook preBuild
 
@@ -271,11 +266,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  # Tests on ofBorg’s x86_64-darwin platforms are so unstable that a random one
-  # will fail every other run. There’s a deeper problem here; we might as well
-  # disable them entirely so at least the other platforms get to benefit from
-  # testing.
-  doCheck = stdenv.hostPlatform.system != "x86_64-darwin";
+  doCheck = true;
 
   # From the INSTALL docs
   checkPhase = ''
@@ -322,8 +313,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    # Broken since 2025-09-05 https://hydra.nixos.org/job/nixpkgs/staging-next/sbcl.x86_64-darwin
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
     description = "Common Lisp compiler";
     homepage = "https://sbcl.org";
     license = lib.licenses.publicDomain; # and FreeBSD
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 538fa0212d03..cf50a2c5f350 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -106,7 +106,7 @@ with haskellLib;
           # to bogus references to some dependencies.
           overrideCabal (
             old:
-            lib.optionalAttrs (pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64) {
+            lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
               postInstall = ''
                 ${old.postInstall or ""}
                 remove-references-to -t ${scope.HTTP} "$out/bin/.cabal-wrapped"
@@ -2855,16 +2855,7 @@ with haskellLib;
   monad-bayes =
     # Floating point precision issues. Test suite is only checked on x86_64.
     # https://github.com/tweag/monad-bayes/issues/368
-    dontCheckIf
-      (
-        let
-          inherit (pkgs.stdenv) hostPlatform;
-        in
-        !hostPlatform.isx86_64
-        # Presumably because we emulate x86_64-darwin via Rosetta, x86_64-darwin
-        # also fails on Hydra
-        || hostPlatform.isDarwin
-      )
+    dontCheckIf (!pkgs.stdenv.hostPlatform.isx86_64)
       # Too strict bounds on brick (<2.6), vty (<6.3)
       # https://github.com/tweag/monad-bayes/issues/378
       (doJailbreak super.monad-bayes);
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index ea76a96800e8..a335355ea620 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -466,23 +466,4 @@ self: super:
     tmp-proc-postgres = dontCheck super.tmp-proc-postgres;
 
   }
-  // lib.optionalAttrs pkgs.stdenv.hostPlatform.isx86_64 {
-    # x86_64-darwin
-
-    # tests appear to be failing to link or something:
-    # https://hydra.nixos.org/build/174540882/nixlog/9
-    regex-rure = dontCheck super.regex-rure;
-    # same
-    # https://hydra.nixos.org/build/174540882/nixlog/9
-    jacinda = dontCheck super.jacinda;
-
-    # Greater floating point error on x86_64-darwin (!) for some reason
-    # https://github.com/ekmett/ad/issues/113
-    ad = overrideCabal (drv: {
-      testFlags = drv.testFlags or [ ] ++ [
-        "-p"
-        "!/issue-108/"
-      ];
-    }) super.ad;
-  }
 )
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b108be58aa8a..af16d9d41373 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1805,7 +1805,7 @@ builtins.intersectAttrs super {
         ''
         # Prevent erroneous references to other libraries that use Paths_ modules
         # on aarch64-darwin. Note that references to the data outputs are not removed.
-        + lib.optionalString (with pkgs.stdenv; hostPlatform.isDarwin && hostPlatform.isAarch64) ''
+        + lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
           remove-references-to -t "${self.shake.out}" "$out/bin/.nvfetcher-wrapped"
           remove-references-to -t "${self.js-jquery.out}" "$out/bin/.nvfetcher-wrapped"
           remove-references-to -t "${self.js-flot.out}" "$out/bin/.nvfetcher-wrapped"
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 646bf961f038..ab9eedebeaf4 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -133,9 +133,7 @@ stdenv.mkDerivation {
   ++ optional odbcSupport "--with-odbc=${unixodbc}"
   ++ optional wxSupport "--enable-wx"
   ++ optional enableSystemd "--enable-systemd"
-  ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit"
-  # make[3]: *** [yecc.beam] Segmentation fault: 11
-  ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--disable-jit";
+  ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit";
 
   installTargets = [
     "install"
diff --git a/pkgs/development/libraries/libubox/default.nix b/pkgs/development/libraries/libubox/default.nix
index 36d031d7525f..765ba01d984f 100644
--- a/pkgs/development/libraries/libubox/default.nix
+++ b/pkgs/development/libraries/libubox/default.nix
@@ -43,12 +43,6 @@ stdenv.mkDerivation {
     done
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      "-Wno-error=gnu-folding-constant"
-    ]
-  );
-
   meta = {
     description = "C utility functions for OpenWrt";
     homepage = "https://git.openwrt.org/?p=project/libubox.git;a=summary";
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 13919ee6877d..10af6fa5af42 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -154,8 +154,6 @@ let
         { ${name "lnx_intel64"} = ""; }
       else if effectiveStdenv.hostPlatform.system == "i686-linux" then
         { ${name "lnx_ia32"} = ""; }
-      else if effectiveStdenv.hostPlatform.system == "x86_64-darwin" then
-        { ${name "mac_intel64"} = ""; }
       else
         throw "ICV is not available for this platform (or not yet supported by this package)";
     dst = ".cache/ippicv";
@@ -645,13 +643,7 @@ effectiveStdenv.mkDerivation {
 
     tests = {
       inherit (gst_all_1) gst-plugins-bad;
-    }
-    // optionalAttrs (!effectiveStdenv.hostPlatform.isDarwin) {
-      inherit qimgv;
-      withIpp = opencv4.override { enableIpp = true; };
-    }
-    // optionalAttrs (!enablePython) { pythonEnabled = pythonPackages.opencv4; }
-    // optionalAttrs (effectiveStdenv.buildPlatform != "x86_64-darwin") {
+
       opencv4-tests = callPackage ./tests.nix {
         inherit
           enableGStreamer
@@ -663,6 +655,11 @@ effectiveStdenv.mkDerivation {
         inherit opencv4;
       };
     }
+    // optionalAttrs (!effectiveStdenv.hostPlatform.isDarwin) {
+      inherit qimgv;
+      withIpp = opencv4.override { enableIpp = true; };
+    }
+    // optionalAttrs (!enablePython) { pythonEnabled = pythonPackages.opencv4; }
     // optionalAttrs enableCuda {
       no-libstdcxx-errors = callPackage ./libstdcxx-test.nix { attrName = "opencv4"; };
     };
diff --git a/pkgs/development/libraries/qt-5/modules/qt3d.nix b/pkgs/development/libraries/qt-5/modules/qt3d.nix
index f8fd88c1fc80..f416f8a5ef53 100644
--- a/pkgs/development/libraries/qt-5/modules/qt3d.nix
+++ b/pkgs/development/libraries/qt-5/modules/qt3d.nix
@@ -18,7 +18,5 @@ qtModule {
     "bin"
   ];
   # error: use of undeclared identifier 'stat64'
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "-Dstat64=stat";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Dstat64=stat";
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtdatavis3d.nix b/pkgs/development/libraries/qt-5/modules/qtdatavis3d.nix
index a6979dfc7ef0..3dcdd9df4255 100644
--- a/pkgs/development/libraries/qt-5/modules/qtdatavis3d.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtdatavis3d.nix
@@ -18,7 +18,5 @@ qtModule {
     "bin"
   ];
   # error: use of undeclared identifier 'stat64'
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "-Dstat64=stat";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Dstat64=stat";
 }
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
index 4c80fa46ca38..e8a22ce06571 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
@@ -1,6 +1,4 @@
 {
-  lib,
-  stdenv,
   buildDunePackage,
   mirage-crypto,
   ohex,
@@ -26,14 +24,6 @@ buildDunePackage {
     randomconv
   ];
 
-  # test_entropy relies on timer jitter and is flaky on x86_64-darwin.
-  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    substituteInPlace tests/dune \
-      --replace-fail \
-        '(enabled_if (and (<> %{architecture} "arm64") (<> %{architecture} "riscv")))' \
-        '(enabled_if false)'
-  '';
-
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [
     digestif
diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
index 72c76e3e7ca7..1fe94518d3b5 100644
--- a/pkgs/development/ocaml-modules/sail/default.nix
+++ b/pkgs/development/ocaml-modules/sail/default.nix
@@ -43,7 +43,7 @@ buildDunePackage {
     menhir
     lem
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.sigtool
   ];
 
diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 8e0ba0aa790e..d24bb53c7297 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -179,10 +179,6 @@ buildPythonPackage (finalAttrs: {
 
     # ImportError: cannot import name 'PretrainedConfig' from 'transformers.modeling_utils'
     "test_nested_hook"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # RuntimeError: torch_shm_manager: execl failed: Permission denied
-    "CheckpointTest"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 8feebb490eed..e5381b7a7ed8 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -130,10 +129,6 @@ buildPythonPackage (finalAttrs: {
     # Timeout
     "test_efficient_loo_cv_with_fully_bayesian_model"
     "test_fitting_auxiliary_experiment_dataset"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # flaky
-    "test_gen_with_expanded_parameter_space"
   ];
 
   pythonImportsCheck = [ "ax" ];
diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 2e4fd2a14fc8..7cb23f02ab71 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -132,7 +132,7 @@ buildPythonPackage (finalAttrs: {
     "test_with_groups"
     "test_with_user_values"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Python crash (in matplotlib)
     # Fatal Python error: Aborted
     "test_categorical_response"
diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
index 3f85509f057b..ba142d9c22be 100644
--- a/pkgs/development/python-modules/boost-histogram/default.nix
+++ b/pkgs/development/python-modules/boost-histogram/default.nix
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
       # Trace/BPT trap: 5
       "test_round_trip_3d_histogram_json"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Segfaults: boost_histogram/_internal/hist.py", line 799 in sum
       # Fatal Python error: Segmentation fault
       "test_numpy_conversion_4"
diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index d1fc495abf3a..2fb3294c0f80 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -114,7 +114,7 @@ buildPythonPackage (finalAttrs: {
     # RuntimeError: required keyword attribute 'value' has the wrong type
     "test_posterior_in_trace_mode"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Numerical error slightly above threshold
     # AssertionError: Tensor-likes are not close!
     "test_model_list_gpytorch_model"
diff --git a/pkgs/development/python-modules/capstone/4.nix b/pkgs/development/python-modules/capstone/4.nix
index 7d87a84526e5..18ced668b487 100644
--- a/pkgs/development/python-modules/capstone/4.nix
+++ b/pkgs/development/python-modules/capstone/4.nix
@@ -32,7 +32,7 @@ buildPythonPackage {
 
   # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
   # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
-  setupPyBuildFlags = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--plat-name"
     "macosx_11_0"
   ];
diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
index eaa600be1ba1..f8bd052fd1a4 100644
--- a/pkgs/development/python-modules/capstone/default.nix
+++ b/pkgs/development/python-modules/capstone/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
   # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
-  setupPyBuildFlags = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--plat-name"
     "macosx_11_0"
   ];
diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
index 858e9abc4110..73ded35f5d8e 100644
--- a/pkgs/development/python-modules/captum/default.nix
+++ b/pkgs/development/python-modules/captum/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
       # to hardcoded port number used for rendezvous
       "tests/attr/test_data_parallel.py"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Issue reported upstream at https://github.com/pytorch/captum/issues/1447
       "tests/concept/test_tcav.py"
     ];
diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index 3e91f4bdf291..a4e842172b39 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -120,12 +120,12 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  preCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
     export no_proxy='*';
   '';
 
-  postCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  postCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     unset no_proxy
   '';
 
diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index 68026c9214ad..4d3a42e17f14 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -112,15 +112,10 @@ buildPythonPackage (finalAttrs: {
 
     # AssertionError: assert(np.allclose(grad_u.data, grad_v.data, rtol=tolerance, atol=tolerance))
     "test_gradient_equivalence"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+
     # Numerical tests
     "test_lm_fb"
     "test_lm_ds"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Numerical error
-    "test_pow_precision"
   ];
 
   disabledTestPaths =
diff --git a/pkgs/development/python-modules/dmsuite/default.nix b/pkgs/development/python-modules/dmsuite/default.nix
index 3f0907a2eaab..cc18b6477a6e 100644
--- a/pkgs/development/python-modules/dmsuite/default.nix
+++ b/pkgs/development/python-modules/dmsuite/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   ];
 
   # Slight precision error probably due to different BLAS backend on Darwin
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     "test_cheb_scaled"
   ];
 
diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
index 3f73e276b9c5..c2e7fcd81481 100644
--- a/pkgs/development/python-modules/flask-session/default.nix
+++ b/pkgs/development/python-modules/flask-session/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
 
@@ -67,8 +66,7 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  # Hang indefinitely
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  doCheck = true;
 
   meta = {
     description = "Flask extension that adds support for server-side sessions";
diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index a2256c02a1ce..3e43646b5baf 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -66,14 +66,6 @@ buildPythonPackage (finalAttrs: {
     "test_half"
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Hang forever
-    "test/examples/test_spectral_mixture_gp_regression.py"
-    "test/kernels/test_spectral_mixture_kernel.py"
-    "test/utils/test_nearest_neighbors.py"
-    "test/variational/test_nearest_neighbor_variational_strategy.py"
-  ];
-
   meta = {
     description = "Highly efficient and modular implementation of Gaussian Processes, with GPU acceleration";
     homepage = "https://gpytorch.ai";
diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index 1fbeb83e6aa8..c2af61fcd52e 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage rec {
   };
 
   # trustme uses pyopenssl
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = [
     chardet
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 767d8f5a1aee..25313e7a1af3 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -426,8 +426,6 @@ let
   platformTag =
     if effectiveStdenv.hostPlatform.isLinux then
       "manylinux2014_${arch}"
-    else if effectiveStdenv.system == "x86_64-darwin" then
-      "macosx_10_9_${arch}"
     else if effectiveStdenv.system == "aarch64-darwin" then
       "macosx_11_0_${arch}"
     else
diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 2a1603024264..05c9f69243b2 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -91,7 +91,7 @@ buildPythonPackage (finalAttrs: {
     "test_load_resample"
     "test_loadx"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError (numerical comparison fails)
     "test_beat_track_multi"
     "test_beat_track_multi_bpm_vector"
diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index 7872d821bc2c..52683a021b1c 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -85,8 +85,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # ModuleNotFoundError: No module named '_watchdog_fsevents'
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  doCheck = true;
 
   preCheck = ''
     export HOME=$(mktemp -d)
diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
index 4bfbb8e3e8ae..badbe4878b64 100644
--- a/pkgs/development/python-modules/mmcv/default.nix
+++ b/pkgs/development/python-modules/mmcv/default.nix
@@ -147,10 +147,6 @@ buildPythonPackage (finalAttrs: {
     "test_ycbcr2rgb"
     "test_ycbcr2bgr"
     "test_tensor2imgs"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Fatal Python error: Segmentation fault
-    "test_transform"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/mpmath/default.nix b/pkgs/development/python-modules/mpmath/default.nix
index a1daf9120245..01c2299b1d8c 100644
--- a/pkgs/development/python-modules/mpmath/default.nix
+++ b/pkgs/development/python-modules/mpmath/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   gmpy2,
@@ -47,16 +46,6 @@ buildPythonPackage (finalAttrs: {
     pexpect
   ];
 
-  # Ugly hack to preserve the hash on non-`x86_64-darwin` platforms
-  ${if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then "disabledTests" else null} =
-    [
-      # Expected:
-      #     -0.5440211108893698
-      # Got:
-      #     -0.5440211108893699
-      "contexts.rst"
-    ];
-
   meta = {
     homepage = "https://mpmath.org/";
     description = "Pure-Python library for multiprecision floating arithmetic";
diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index 5c18cb00ba2b..e826ad2eb2f7 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -29,10 +28,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "mygpoclient/http_test.py"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 35096f7f9bea..aefbe378e0e5 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   dask,
   duckdb,
@@ -100,11 +99,6 @@ buildPythonPackage (finalAttrs: {
     "test_backend_version[pyspark[connect]]"
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Segfault in included polars/lazyframe
-    "tests/tpch_q1_test.py"
-  ];
-
   pytestFlags = [
     "-Wignore::DeprecationWarning"
   ];
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 97841e132ea2..3501ffc21155 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -166,10 +166,6 @@ buildPythonPackage (finalAttrs: {
     "test_floor_division_errors" # FloatingPointError: invalid value encountered in floor_divide
     "test_unary_spurious_fpexception" # AssertionError: Got warnings: [<warnings.WarningMessage ...>]
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # AssertionError: (np.int64(0), np.longdouble('9.9999999999999994515e-21'), np.longdouble('3.9696755572509052902e+20'), 'arctanh')
-    "test_loss_of_precision"
-  ]
   ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
     # https://github.com/numpy/numpy/issues/29918
     "test_sq_cases"
diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index 2a516b537062..721b84fb3b61 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -101,7 +101,7 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "test_clipboard" # FileNotFoundError: [Errno 2] No such file or directory: 'pbcopy'
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Disable tests for types that are not supported on aarch64 in `numpy` < 2.0
     "test_astype_float" # `f16` and `float128`
     "test_astype_complex" # `c32` and `complex256`
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 1b3520df7820..789cd2820983 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -218,7 +218,7 @@ let
       # AssertionError: Did not see expected warning of class 'FutureWarning'
       "test_parsing_tzlocal_deprecated"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # tests/generic/test_finalize.py::test_binops[and_-args4-right] - AssertionError: assert {} == {'a': 1}
       "test_binops"
       # These tests are unreliable on aarch64-darwin. See https://github.com/pandas-dev/pandas/issues/38921.
diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
index 25d3eb02d79f..d627ab20a334 100644
--- a/pkgs/development/python-modules/picos/default.nix
+++ b/pkgs/development/python-modules/picos/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
         --replace-fail "mappingproxy(OrderedDict({'x': <3×1 Real Variable: x>}))" "mappingproxy(OrderedDict([('x', <3×1 Real Variable: x>)]))"
     ''
     # TypeError: '<=' not supported between instances of 'ComplexAffineExpression' and 'float'
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       rm tests/ptest_quantentr.py
     '';
 
diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 534823a37fa9..897b1309d94e 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     tomli-w
   ];
 
-  preCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
     export no_proxy='*';
   '';
diff --git a/pkgs/development/python-modules/piper-phonemize/default.nix b/pkgs/development/python-modules/piper-phonemize/default.nix
index 6ba5a0ebf495..6e78c4d81842 100644
--- a/pkgs/development/python-modules/piper-phonemize/default.nix
+++ b/pkgs/development/python-modules/piper-phonemize/default.nix
@@ -31,8 +31,6 @@ buildPythonPackage {
   doCheck = false;
 
   meta = {
-    # dylib import fails with no LC_RPATH's found
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86;
     description = "Phonemization library used by Piper text to speech system";
     inherit (piper-phonemize-native.meta) homepage license maintainers;
   };
diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 0c5ccd4eb5d5..c70e467da35b 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -52,13 +51,6 @@ buildPythonPackage rec {
     })
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # AssertionError: Arrays are not almost equal to 6 decimals
-    "tests/distributions/test_normal_full.py::test_fit"
-    "tests/distributions/test_normal_full.py::test_from_summaries"
-    "tests/distributions/test_normal_full.py::test_serialization"
-  ];
-
   disabledTests = [
     # AssertionError: Arrays are not almost equal to 6 decimals
     "test_sample"
diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 2ec4c2da4391..522d5da807f2 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -91,7 +91,7 @@ buildPythonPackage rec {
     "test_clear_via_assign_none_inside_callback_resets_socketp"
     "test_multi_unassign_inside_socket_callback"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fatal Python error: Segmentation fault
     "cadata_test"
   ];
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 8a572b910fc2..62bbc998f3c4 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     # Due to bug in SIP .whl name generation we have to bump minimal macos sdk upto 11.0 for
     # aarch64-darwin. This patch can be removed once SIP will fix it in upstream,
     # see https://github.com/NixOS/nixpkgs/pull/186612#issuecomment-1214635456.
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       minimum-macos-version = "11.0"
     ''
     + ''
diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
index 26c4123b0d74..aee511db335e 100644
--- a/pkgs/development/python-modules/pytest-forked/default.nix
+++ b/pkgs/development/python-modules/pytest-forked/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 4179c6ab3c2a..cb2775dc6395 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -56,10 +56,6 @@ buildPythonPackage (finalAttrs: {
 
   env.RAPIDFUZZ_BUILD_EXTENSION = 1;
 
-  preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    export CMAKE_ARGS="-DCMAKE_CXX_COMPILER_AR=$AR -DCMAKE_CXX_COMPILER_RANLIB=$RANLIB"
-  '';
-
   optional-dependencies = {
     all = [ numpy ];
   };
diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 6f5c636620f1..95ed8e1783ba 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -64,13 +64,13 @@ buildPythonPackage (finalAttrs: {
     "TestRequests"
     "TestTimeout"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fatal Python error: Aborted
     "test_basic_response"
     "test_text_response"
   ];
 
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # Fatal Python error: Aborted
     "tests/test_lowlevel.py"
   ];
diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index e7e774e60c49..6c5badf8b84b 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -55,8 +55,7 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  # redisTestHook does not work on darwin-x86_64
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  doCheck = true;
 
   disabledTests =
     lib.optionals
diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
index fe4bd89a3e08..543775d956a6 100644
--- a/pkgs/development/python-modules/scikit-image/default.nix
+++ b/pkgs/development/python-modules/scikit-image/default.nix
@@ -127,7 +127,7 @@ let
       # See https://github.com/scikit-image/scikit-image/issues/7061 and https://github.com/scikit-image/scikit-image/issues/7104
       "skimage/measure/tests/test_fit.py"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # https://github.com/scikit-image/scikit-image/issues/7104
       "skimage/measure/tests/test_moments.py"
     ];
diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index e49a81ab3ba8..ff530bfff8d0 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -42,7 +42,7 @@ let
       # Flaky numerical assertion (AssertionError)
       "test_baseline_predict"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # floating point mismatch on aarch64
       # 27079905.88052468 too far from 27079905.880496684
       "test_coxnet"
diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 23b577be470f..96e14b033998 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -117,7 +117,7 @@ buildPythonPackage (finalAttrs: {
     # see: https://github.com/scipy/scipy/issues/25522
     "test_convergence"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # The following tests are broken on aarch64-darwin with newer compilers and library versions.
     # See https://github.com/scipy/scipy/issues/18308
     "test_a_b_neg_int_after_euler_hypergeometric_transformation"
@@ -144,7 +144,7 @@ buildPythonPackage (finalAttrs: {
     "test_support_moments_sample"
   ];
 
-  doCheck = !(stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin);
+  doCheck = true;
 
   preConfigure = ''
     # Helps parallelization a bit
@@ -181,7 +181,7 @@ buildPythonPackage (finalAttrs: {
   #
   #         ldr     x0, [x0, ___stack_chk_guard];momd
   #
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [
     "stackprotector"
   ];
 
diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index 79d52056f024..f25b55a6fdd0 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     cd $out
   '';
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # FIXME(lf-): these logging tests are broken, which is definitely our
     # fault. I've tried figuring out the cause and failed.
     #
diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
index e046eff43734..562f75989cce 100644
--- a/pkgs/development/python-modules/sourmash/default.nix
+++ b/pkgs/development/python-modules/sourmash/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage rec {
     # argparse subparser usage prefix changed in 3.14
     "test_cmd_3"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # rocksdb segfaults pytest workers
     "rocksdb"
     "disk_revindex"
diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index b01ec4f2cad4..67ae9bd6a795 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -289,19 +289,9 @@ buildPythonPackage (finalAttrs: {
     # AttributeError: module 'tinygrad.runtime.autogen.libclang' has no attribute 'clang_parseTranslationUnit'
     "test_gen_from_header"
     "test_struct_ordering"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+
     # Exception: forward pass failed shape (2, 3, 64, 64)
     "test_cast"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # AssertionError: Expected 1 operations, got 3
-    # assert 3 == 1
-    #  +  where 3 = len([ExecItem(ast=UOp(Ops.SINK, dtypes.void, arg=None, src=...
-    #  +  and   1 = len([{'cnt': 3, 'type': 'graph'}])
-    #
-    # test/test_jit.py:695: AssertionError
-    "TestJitGraphSplit"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 4c4b1c6321af..6880a1315dd9 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -88,7 +88,7 @@
 
   # Disable MKLDNN on aarch64-darwin, it negatively impacts performance,
   # this is also what official pytorch build does
-  mklDnnSupport ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
+  mklDnnSupport ? !stdenv.hostPlatform.isDarwin,
 
   # virtual pkg that consistently instantiates blas across nixpkgs
   # See https://github.com/NixOS/nixpkgs/pull/83888
diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 1a072ccffc67..6084fdac3b7b 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -36,9 +36,7 @@ let
     isDarwin
     isLinux
     isAarch64
-    isx86_64
     ;
-  isAarch64Darwin = isDarwin && isAarch64;
   isAarch64Linux = isLinux && isAarch64;
 in
 buildPythonPackage (finalAttrs: {
@@ -53,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-szPyGqvvXSboDRcsLKAkXSBI+Kgx4Fganw/SlONimcY=";
   };
 
-  patches = lib.optionals isAarch64Darwin [
+  patches = lib.optionals isDarwin [
     ./use-system-cpuinfo.patch
     (replaceVars ./use-llvm-openmp.patch {
       inherit (llvmPackages) openmp;
@@ -64,12 +62,12 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
-  nativeBuildInputs = lib.optionals isAarch64Darwin [
+  nativeBuildInputs = lib.optionals isDarwin [
     cmake
   ];
   dontUseCmakeConfigure = true;
 
-  buildInputs = lib.optionals isAarch64Darwin [
+  buildInputs = lib.optionals isDarwin [
     cpuinfo
   ];
 
@@ -287,15 +285,6 @@ buildPythonPackage (finalAttrs: {
     "test_workflow_e2e_numerics_config1"
     "test_workflow_e2e_numerics_config4"
     "test_workflow_e2e_numerics_config5"
-  ]
-  ++ lib.optionals (isDarwin && isx86_64) [
-    # Flaky: [gw0] node down: keyboard-interrupt
-    "test_int8_weight_only_quant_with_freeze_0_cpu"
-    "test_int8_weight_only_quant_with_freeze_1_cpu"
-    "test_int8_weight_only_quant_with_freeze_2_cpu"
-
-    # Illegal instruction in subclass_4bit.py::dequantize
-    "test_subclass_slice"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index ab843692ac90..744d7a0c0d8d 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     geoip
   ];
 
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   pythonImportsCheck = [ "txtorcon" ];
 
diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
index ebcb8f64419a..c9b256e36805 100644
--- a/pkgs/development/python-modules/typesense/default.nix
+++ b/pkgs/development/python-modules/typesense/default.nix
@@ -99,7 +99,5 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/typesense/typesense-python";
     license = lib.licenses.asl20;
     teams = [ lib.teams.ngi ];
-    # on x86_64-darwin the typesense server doesn't start
-    badPlatforms = [ "x86_64-darwin" ];
   };
 })
diff --git a/pkgs/development/python-modules/unicorn/default.nix b/pkgs/development/python-modules/unicorn/default.nix
index 661a9faa420c..8e27f4e29b21 100644
--- a/pkgs/development/python-modules/unicorn/default.nix
+++ b/pkgs/development/python-modules/unicorn/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     ]
     # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
     # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "--plat-name"
       "macosx_11_0"
     ];
diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
index 4f6d11c786af..99cecf6acb23 100644
--- a/pkgs/development/python-modules/vector/default.nix
+++ b/pkgs/development/python-modules/vector/default.nix
@@ -74,10 +74,6 @@ buildPythonPackage (finalAttrs: {
     "test_method_transform2D"
     "test_method_transform3D"
     "test_method_transform4D"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # AssertionError: assert 2.1073424255447017e-08 == 0.0
-    "test_issue_463"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index eeecf41ef2da..a377a676a93a 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -47,22 +47,9 @@ buildPythonPackage rec {
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     # segfaults the testsuite
     "tests/test_emitter.py"
-    # unsupported on x86_64-darwin
     "tests/test_fsevents.py"
     # fails to stop process in teardown
     "tests/test_0_watchmedo.py::test_auto_restart_subprocess_termination"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # FileCreationEvent != FileDeletionEvent
-    "tests/test_emitter.py::test_separate_consecutive_moves"
-    "tests/test_observers_polling.py::test___init__"
-    # segfaults
-    "tests/test_delayed_queue.py::test_delayed_get"
-    "tests/test_emitter.py::test_delete"
-    # AttributeError: '_thread.RLock' object has no attribute 'key'"
-    "tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # segfaults
     "tests/test_delayed_queue.py::test_delayed_get"
     "tests/test_0_watchmedo.py::test_tricks_from_file"
diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index 55271c0b264d..e0a9f6a924e9 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    metal = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    metal = lib.optionals stdenv.hostPlatform.isDarwin [
       mlx-lm
     ];
   };
diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
index ab677396f6df..b2d1367f8ba8 100644
--- a/pkgs/development/python-modules/xmlsec/default.nix
+++ b/pkgs/development/python-modules/xmlsec/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -87,11 +86,6 @@ buildPythonPackage (finalAttrs: {
     "tests/test_doc_examples.py"
   ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # AssertionError: memory leak detected
-    "test_reinitialize_module"
-  ];
-
   pythonImportsCheck = [ "xmlsec" ];
 
   meta = {
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index e1a1937df9c2..df915aac506f 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -592,9 +592,7 @@ in
     ]
     ++ lib.optional stdenv.hostPlatform.isDarwin cctools
     ++ lib.optional (
-      lib.versionAtLeast attrs.version "1.53.0"
-      && stdenv.hostPlatform.isDarwin
-      && stdenv.hostPlatform.isAarch64
+      lib.versionAtLeast attrs.version "1.53.0" && stdenv.hostPlatform.isDarwin
     ) autoSignDarwinBinariesHook;
     buildInputs = [ openssl ];
     hardeningDisable = [ "format" ];
diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 33a24f016005..48fe659737a3 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -117,15 +117,10 @@ let
         prePatch = ''
           sed -i 's,[^"]*/var/log,/var/log,g' storage/mroonga/vendor/groonga/CMakeLists.txt
         '';
-        env =
-          lib.optionalAttrs (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isGnu) {
-            # MariaDB uses non-POSIX fopen64, which musl only conditionally defines.
-            NIX_CFLAGS_COMPILE = "-D_LARGEFILE64_SOURCE";
-          }
-          // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) {
-            # Detection of netdb.h doesnt work for some reason on x86_64-darwin
-            NIX_CFLAGS_COMPILE = "-DHAVE_NETDB_H";
-          };
+        env = lib.optionalAttrs (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isGnu) {
+          # MariaDB uses non-POSIX fopen64, which musl only conditionally defines.
+          NIX_CFLAGS_COMPILE = "-D_LARGEFILE64_SOURCE";
+        };
 
         patches = [
           ./patch/cmake-includedir.patch
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 0ddb6047078b..aa956b03fb2d 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -228,12 +228,10 @@ in
     makeBinaryWrapper = pkgs.makeBinaryWrapper.override {
       # Enable sanitizers in the tests only, to avoid the performance cost in regular usage.
       # The sanitizers cause errors on aarch64-darwin, see https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-994132734
-      sanitizers =
-        optionals (!(pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64))
-          [
-            "undefined"
-            "address"
-          ];
+      sanitizers = optionals (!pkgs.stdenv.hostPlatform.isDarwin) [
+        "undefined"
+        "address"
+      ];
     };
   };
 
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index f4233cfbe321..d06bb9a33126 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -95,11 +95,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
     (lib.cmakeBool "HDF5_BUILD_HL_LIB" (!threadsafe))
-    # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
-    # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
-    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
-      with stdenv.hostPlatform; !(isDarwin && isx86_64)
-    ))
+    (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" true)
   ]
   ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
 
diff --git a/pkgs/tools/misc/tdarr/node.nix b/pkgs/tools/misc/tdarr/node.nix
index 7be9a1f11a28..89fac1ef1c5b 100644
--- a/pkgs/tools/misc/tdarr/node.nix
+++ b/pkgs/tools/misc/tdarr/node.nix
@@ -7,7 +7,6 @@ callPackage ./common.nix { } {
   hashes = {
     linux_x64 = "sha256-F7P0DZ4J10cgwbME1qcWYnJcMlcsALJ+z6u/eVTv5g0=";
     linux_arm64 = "sha256-oKapd+SjpercZecXCjojbsjHem5oWxctycj/woD0Bwc=";
-    darwin_x64 = "sha256-RmRngSwtU5ZMlE8yPy+Am6DzMmuiFihbeIk1yn/85Gc=";
     darwin_arm64 = "sha256-muqjEYYTDckM8FesRrE8rAxPOIzMyLcnXOSGcfKfw5Y=";
   };
 
diff --git a/pkgs/tools/misc/tdarr/server.nix b/pkgs/tools/misc/tdarr/server.nix
index 6e2bb2390d7a..873a4afa89df 100644
--- a/pkgs/tools/misc/tdarr/server.nix
+++ b/pkgs/tools/misc/tdarr/server.nix
@@ -7,7 +7,6 @@ callPackage ./common.nix { } {
   hashes = {
     linux_x64 = "sha256-dAXcBPJ8wOxx4gg50mN6nEgUcDqEOn17eByX2FvphrQ=";
     linux_arm64 = "sha256-MDDhkSmMTiOEezKpInR86TItkVnX20IKblUf2JUKnKg=";
-    darwin_x64 = "sha256-faCNm8eeJzQq3Doyac/vtmx80dOTaWVMIErgNwz77xk=";
     darwin_arm64 = "sha256-NNEvCFZvPJFy6Elh7voeSe847bGVJpnOt/ac5nLEy7Y=";
   };
 
diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 2cdc55e53c86..449c8f844931 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -20,9 +20,6 @@ let
   showLibs = pkg: old: { preCheck = "echo $CHEZSCHEMELIBDIRS"; };
   runTests = pkg: old: { doCheck = true; };
   brokenOnAarch64 = _: lib.addMetaAttrs { broken = stdenv.hostPlatform.isAarch64; };
-  brokenOnx86_64Darwin = lib.addMetaAttrs {
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
-  };
   brokenOnDarwin = lib.addMetaAttrs { broken = stdenv.hostPlatform.isDarwin; };
 in
 {
diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index d89c335cb8c2..4cc533fa5991 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -22,8 +22,6 @@ let
   pname = "ghidra";
   version = "12.1.4";
 
-  isMacArm64 = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
-
   releaseName = "NIX";
   distroPrefix = "ghidra_${version}_${releaseName}";
   src = fetchFromGitHub {
@@ -133,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
   gradleFlags = [
     "-Dorg.gradle.java.home=${openjdk21}"
   ]
-  ++ lib.optionals isMacArm64 [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # For some reason I haven't been able to figure out yet, ghidra builds for
     # arm64 seems to build the x64 binaries of the decompiler. These fail to
     # build due to trying to link the x64 object files with arm64 stdc++
@@ -219,6 +217,5 @@ stdenv.mkDerivation (finalAttrs: {
       roblabla
       vringar
     ];
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56fd1639ea88..bd20493d72aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3553,12 +3553,7 @@ with pkgs;
 
   stack =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (
-      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-        lib.id
-      else
-        haskell.lib.compose.justStaticExecutables
-    )
+    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
       haskellPackages.stack;
 
   hlint = haskell.lib.compose.justStaticExecutables haskellPackages.hlint;
@@ -4975,12 +4970,7 @@ with pkgs;
 
   haskell-ci =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (
-      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-        lib.id
-      else
-        haskell.lib.compose.justStaticExecutables
-    )
+    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
       haskellPackages.haskell-ci;
 
   nexusmods-app-unfree = nexusmods-app.override {
@@ -5081,12 +5071,7 @@ with pkgs;
 
   shake =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (
-      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-        lib.id
-      else
-        haskell.lib.compose.justStaticExecutables
-    )
+    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
       haskellPackages.shake;
 
   shellcheck = callPackage ../development/tools/shellcheck {
@@ -5923,12 +5908,7 @@ with pkgs;
 
   matterhorn =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (
-      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-        lib.id
-      else
-        haskell.lib.compose.justStaticExecutables
-    )
+    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
       haskellPackages.matterhorn;
 
   inherit
@@ -8359,12 +8339,7 @@ with pkgs;
   hledger-ui = haskell.lib.compose.justStaticExecutables haskellPackages.hledger-ui;
   hledger-web =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (
-      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-        lib.id
-      else
-        haskell.lib.compose.justStaticExecutables
-    )
+    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
       haskellPackages.hledger-web;
   hledger-utils = with python3.pkgs; toPythonApplication hledger-utils;
 
@@ -9310,12 +9285,7 @@ with pkgs;
 
   bench =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
-    (
-      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
-        lib.id
-      else
-        haskell.lib.compose.justStaticExecutables
-    )
+    (if stdenv.hostPlatform.isDarwin then lib.id else haskell.lib.compose.justStaticExecutables)
       haskellPackages.bench;
 
   ### GAMES
@@ -10175,7 +10145,7 @@ with pkgs;
   nix-serve-ng =
     # FIXME: manually eliminate incorrect references on aarch64-darwin,
     # see https://github.com/NixOS/nixpkgs/issues/318013
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+    if stdenv.hostPlatform.isDarwin then
       haskellPackages.nix-serve-ng
     else
       haskell.lib.compose.justStaticExecutables haskellPackages.nix-serve-ng;
