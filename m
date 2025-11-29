From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.xfce4-terminal-sixel: init
Date: Sat, 29 Nov 2025 21:55:43 +0000
Message-ID: <466395.patch.98cfcc911ed6@nixpkgs.nixlore.dev>
In-Reply-To: <466395@nixpkgs.nixlore.dev>
References: <466395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466395/commits/98cfcc911ed66ee087188ac7b8ff83d69172ae75
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/xfce4-terminal/default.nix | 7 ++++++-
 pkgs/desktops/xfce/default.nix                             | 3 +++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix b/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
index 7eaf3d0cefc4..b34e4bf48e85 100644
--- a/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
@@ -17,11 +17,16 @@
   libxfce4ui,
   pcre2,
   vte,
+  vte-sixel,
   xfconf,
   nixosTests,
   gitUpdater,
+  withSixel ? false,
 }:
 
+let
+  vte' = if withSixel then vte-sixel else vte;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-terminal";
   version = "1.1.5";
@@ -55,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
     libxfce4ui
     pcre2
-    vte
+    vte'
     xfconf
   ];
 
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index c74183e49995..abc985e535d9 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -88,6 +88,9 @@ makeScopeWithSplicing' {
       xfce4-dict = callPackage ./applications/xfce4-dict { };
 
       xfce4-terminal = callPackage ./applications/xfce4-terminal { };
+      xfce4-terminal-sixel = callPackage ./applications/xfce4-terminal {
+        withSixel = true;
+      };
 
       xfce4-screensaver = callPackage ./applications/xfce4-screensaver { };
 
