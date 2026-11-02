From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] folly: fix cross compilation
Date: Mon, 02 Nov 2026 13:12:15 +0000
Message-ID: <582228.patch.3a4b23805e48@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/3a4b23805e48c921dc7c67716b1ebf5c9f0757a8
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7f9508a3054236a7abacef97c001b005c8f69a8)
---
 pkgs/by-name/fo/folly/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 196179c9e423..c7ae638d3e19 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -8,6 +8,7 @@
   cmake,
   ninja,
   pkg-config,
+  buildPackages,
 
   double-conversion,
   fast-float,
@@ -106,7 +107,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "LIB_INSTALL_DIR" "${placeholder "out"}/lib")
     (lib.cmakeFeature "CMAKE_INSTALL_DIR" "${placeholder "dev"}/lib/cmake/folly")
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (placeholder "dev"))
-  ];
+  ]
+  ++
+    lib.optionals
+      (
+        !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+        && stdenv.hostPlatform.emulatorAvailable buildPackages
+      )
+      [ (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages)) ];
 
   env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
     [
