From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rust-bindgen: Use stdenv.targetPlatform.clang's target & abi, expose targetFlags
Date: Fri, 23 Oct 2026 20:57:42 +0000
Message-ID: <578047.patch.546b7ab27470@nixpkgs.nixlore.dev>
In-Reply-To: <578047@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047/commits/546b7ab27470a9f13d149110344c2ddf620190a9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If stdenv.targetPlatform.clang.target differs from stdenv.targetPlatform.config, then cc-wrapper is injecting extra
flags into CC calls that must be replicated here (because the unwrapped CC is called).

targetFlags are exposed for reuse in rustPlatform.bindgenHook.
---
 .../tools/rust/bindgen/default.nix            | 56 +++++++++++--------
 .../development/tools/rust/bindgen/wrapper.sh |  4 +-
 2 files changed, 36 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index 6831e156dfa7..7bbd96839817 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -9,8 +9,17 @@
 }:
 let
   clang = rust-bindgen-unwrapped.clang;
-  targetFlag =
-    if (!lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform) then
+  targetFlags =
+    if stdenv.targetPlatform.config != stdenv.targetPlatform.clang.target then
+      toString (
+        [
+          "--target=${stdenv.targetPlatform.clang.target}"
+        ]
+        ++ lib.optionals (stdenv.targetPlatform.clang.abi != "") [
+          "-mabi=${stdenv.targetPlatform.clang.abi}"
+        ]
+      )
+    else if (!lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform) then
       "--target=${stdenv.targetPlatform.config}"
     else
       "";
@@ -26,25 +35,28 @@ let
             specified in the buildInputs of your derivation.
           '';
         };
-        passthru.tests = {
-          simple-c = runCommandCC "simple-c-bindgen-tests" { } ''
-            echo '#include <stdlib.h>' > a.c
-            ${self}/bin/bindgen a.c --allowlist-function atoi | tee output
-            grep atoi output
-            touch $out
-          '';
-          simple-cpp = runCommandCC "simple-cpp-bindgen-tests" { } ''
-            echo '#include <cmath>' > a.cpp
-            ${self}/bin/bindgen a.cpp --allowlist-function erf -- -xc++ | tee output
-            grep erf output
-            touch $out
-          '';
-          with-lib = runCommandCC "zlib-bindgen-tests" { buildInputs = [ zlib ]; } ''
-            echo '#include <zlib.h>' > a.c
-            ${self}/bin/bindgen a.c --allowlist-function compress | tee output
-            grep compress output
-            touch $out
-          '';
+        passthru = {
+          inherit targetFlags;
+          tests = {
+            simple-c = runCommandCC "simple-c-bindgen-tests" { } ''
+              echo '#include <stdlib.h>' > a.c
+              ${self}/bin/bindgen a.c --allowlist-function atoi | tee output
+              grep atoi output
+              touch $out
+            '';
+            simple-cpp = runCommandCC "simple-cpp-bindgen-tests" { } ''
+              echo '#include <cmath>' > a.cpp
+              ${self}/bin/bindgen a.cpp --allowlist-function erf -- -xc++ | tee output
+              grep erf output
+              touch $out
+            '';
+            with-lib = runCommandCC "zlib-bindgen-tests" { buildInputs = [ zlib ]; } ''
+              echo '#include <zlib.h>' > a.c
+              ${self}/bin/bindgen a.c --allowlist-function compress | tee output
+              grep compress output
+              touch $out
+            '';
+          };
         };
       }
       # if you modify the logic to find the right clang flags, also modify rustPlatform.bindgenHook
@@ -56,7 +68,7 @@ let
           --replace-fail "@bash@" "${bash}" \
           --replace-fail "@cxxincludes@" "$cxxincludes" \
           --replace-fail "@cincludes@" "$cincludes" \
-          --replace-fail "@targetFlag@" "${targetFlag}" \
+          --replace-fail "@targetFlags@" "${targetFlags}" \
           --replace-fail "@unwrapped@" "${rust-bindgen-unwrapped}"
         chmod +x $out/bin/bindgen
       '';
diff --git a/pkgs/development/tools/rust/bindgen/wrapper.sh b/pkgs/development/tools/rust/bindgen/wrapper.sh
index cd4eff556cc1..ce1313407a0d 100755
--- a/pkgs/development/tools/rust/bindgen/wrapper.sh
+++ b/pkgs/development/tools/rust/bindgen/wrapper.sh
@@ -28,7 +28,7 @@ if [[ -n "$NIX_DEBUG" ]]; then
   set -x;
 fi;
 # shellcheck disable=SC2086
-# targetFlag, cxxflags and NIX_CFLAGS_COMPILE should be word-split
-exec -a "$0" @unwrapped@/bin/bindgen "$@" $sep @targetFlag@ $cxxflags @cincludes@ $NIX_CFLAGS_COMPILE
+# targetFlags, cxxflags and NIX_CFLAGS_COMPILE should be word-split
+exec -a "$0" @unwrapped@/bin/bindgen "$@" $sep @targetFlags@ $cxxflags @cincludes@ $NIX_CFLAGS_COMPILE
 # note that we add the flags after $@ which is incorrect. This is only for the sake
 # of simplicity.
