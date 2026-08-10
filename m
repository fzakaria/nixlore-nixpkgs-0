From: "Mira Chacku Purakal" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: fix aarch64 build
Date: Mon, 10 Aug 2026 12:59:15 +0000
Message-ID: <551136.patch.12a15c82ce7c@nixpkgs.nixlore.dev>
In-Reply-To: <551136@nixpkgs.nixlore.dev>
References: <551136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551136/commits/12a15c82ce7cb2d91ec80633abbc30e2f4669a62
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix | 28 ++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 2ef934025962..0be13a9c3d47 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -61,8 +61,6 @@ flutter344.buildFlutterApplication (
         tebriel
         aleksana
       ];
-      # Refer to https://github.com/NixOS/nixpkgs/issues/545995
-      broken = stdenv.hostPlatform.isAarch64;
       badPlatforms = lib.platforms.darwin;
     }
     // lib.optionalAttrs (targetFlutterPlatform == "linux") {
@@ -118,6 +116,32 @@ flutter344.buildFlutterApplication (
               ln -s ${libwebrtc} third_party/libwebrtc
           '';
 
+          installPhase = ''
+            runHook preInstall
+
+            mkdir $out
+            cp -r ./* $out/
+
+            runHook postInstall
+          '';
+        };
+    }
+    // lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
+      native_toolchain_cmake =
+        { version, src, ... }:
+        stdenv.mkDerivation {
+          pname = "native_toolchain_cmake";
+          inherit version src;
+          inherit (src) passthru;
+
+          postPatch = ''
+            substituteInPlace cmake/aarch64-linux-gnu.toolchain.cmake \
+              --replace-fail "aarch64-linux-gnu-gcc" "gcc"
+
+            substituteInPlace cmake/aarch64-linux-gnu.toolchain.cmake \
+              --replace-fail "aarch64-linux-gnu-g++" "g++"
+          '';
+
           installPhase = ''
             runHook preInstall
 
