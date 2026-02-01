From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] lazarus: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 21:59:31 +0000
Message-ID: <486055.patch.89e57280924a@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055/commits/89e57280924a1a07c837792abdafc66a8d57696f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/lazarus.nix | 49 ++++++++++++----------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 884f0b4b82a0..96e8b93a0951 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -43,6 +43,8 @@ let
     )
   );
 
+  LCL_PLATFORM = if withQt then "qt${qtVersion}" else "gtk2";
+
   qtVersion = lib.versions.major qtbase.version;
 in
 stdenv.mkDerivation rec {
@@ -95,29 +97,30 @@ stdenv.mkDerivation rec {
     "bigide"
   ];
 
-  LCL_PLATFORM = if withQt then "qt${qtVersion}" else "gtk2";
-
-  NIX_LDFLAGS = lib.concatStringsSep " " (
-    [
-      "-L${lib.getLib stdenv.cc.cc}/lib"
-      "-lX11"
-      "-lXext"
-      "-lXi"
-      "-latk-1.0"
-      "-lc"
-      "-lcairo"
-      "-lgcc_s"
-      "-lgdk-x11-2.0"
-      "-lgdk_pixbuf-2.0"
-      "-lglib-2.0"
-      "-lgtk-x11-2.0"
-      "-lpango-1.0"
-    ]
-    ++ lib.optionals withQt [
-      "-L${lib.getLib libqtpas}/lib"
-      "-lQt${qtVersion}Pas"
-    ]
-  );
+  env = {
+    inherit LCL_PLATFORM;
+    NIX_LDFLAGS = toString (
+      [
+        "-L${lib.getLib stdenv.cc.cc}/lib"
+        "-lX11"
+        "-lXext"
+        "-lXi"
+        "-latk-1.0"
+        "-lc"
+        "-lcairo"
+        "-lgcc_s"
+        "-lgdk-x11-2.0"
+        "-lgdk_pixbuf-2.0"
+        "-lglib-2.0"
+        "-lgtk-x11-2.0"
+        "-lpango-1.0"
+      ]
+      ++ lib.optionals withQt [
+        "-L${lib.getLib libqtpas}/lib"
+        "-lQt${qtVersion}Pas"
+      ]
+    );
+  };
 
   preBuild = ''
     mkdir -p $out/share "$out/lazarus"
