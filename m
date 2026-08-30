From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] darwin.ICU: add Linux as a supported platform
Date: Sun, 30 Aug 2026 03:42:23 +0000
Message-ID: <557896.patch.5776a35d7a79@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/5776a35d7a795f54ed224886cc291c80cfcd5533
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift Foundation uses a vendored copy of Apple’s ICU fork in the
implementation of `FoundationInternationalization`. Instead of
maintaining yet another build of ICU, update our existing packaging to
build on Linux to faclitate devendoring swift-corelibs-icu.
---
 .../darwin/by-name/ic/ICU/package.nix         | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
index 935dfd277a8d..c25fbbc03b78 100644
--- a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
@@ -87,7 +87,7 @@ let
       description = "Unicode and globalization support library with Apple customizations";
       license = lib.licenses.icu;
       teams = [ lib.teams.darwin ];
-      platforms = lib.platforms.darwin;
+      platforms = lib.platforms.darwin ++ lib.platforms.linux;
       pkgConfigModules = [
         "icu-i18n"
         "icu-io"
@@ -169,8 +169,7 @@ let
           substituteInPlace "$dev/bin/icu-config" \
             ${lib.concatMapStringsSep " " (r: "--replace-fail '${r.from}' '${r.to}'") replacements}
         ''
-        # Create library with everything reexported to provide the same ABI as the system ICU.
-        + lib.optionalString stdenv.hostPlatform.isDarwin (
+        + (
           if stdenv.hostPlatform.isStatic then
             ''
               ${stdenv.cc.targetPrefix}ar qL "$out/lib/libicucore.a" \
@@ -180,20 +179,33 @@ let
                 "$out/lib/libicuio.a"
             ''
           else
-            ''
-              icuVersion=$(basename "$out/share/icu/"*)
-              ${stdenv.cc.targetPrefix}clang -dynamiclib \
-                -L "$out/lib" \
-                -Wl,-reexport-licuuc \
-                -Wl,-reexport-licudata \
-                -Wl,-reexport-licui18n \
-                -Wl,-reexport-licuio \
-                -compatibility_version 1 \
-                -current_version "$icuVersion" \
-                -install_name "$out/lib/libicucore.A.dylib" \
-                -o "$out/lib/libicucore.A.dylib"
-              ln -s libicucore.A.dylib "$out/lib/libicucore.dylib"
-            ''
+            (
+              lib.optionalString stdenv.hostPlatform.isDarwin ''
+                icuVersion=$(basename "$out/share/icu/"*)
+                ${stdenv.cc.targetPrefix}clang -dynamiclib \
+                  -L "$out/lib" \
+                  -Wl,-reexport-licuuc \
+                  -Wl,-reexport-licudata \
+                  -Wl,-reexport-licui18n \
+                  -Wl,-reexport-licuio \
+                  -compatibility_version 1 \
+                  -current_version "$icuVersion" \
+                  -install_name "$out/lib/libicucore.A.dylib" \
+                  -o "$out/lib/libicucore.A.dylib"
+                ln -s libicucore.A.dylib "$out/lib/libicucore.dylib"
+              ''
+              + lib.optionalString stdenv.hostPlatform.isLinux ''
+                ${stdenv.cc.targetPrefix}cc -shared \
+                  -L "$out/lib" \
+                  -Wl,--no-as-needed \
+                  -licuuc \
+                  -licudata \
+                  -licui18n \
+                  -licuio \
+                  -o "$out/lib/libicucore.so.A"
+                ln -s libicucore.so.A "$out/lib/libicucore.so"
+              ''
+            )
         )
       );
 
