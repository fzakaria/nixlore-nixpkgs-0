From: "Chris B" <blue.iron1752@chrisb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trayscale: 0.19.0 -> 0.21.0
Date: Thu, 12 Nov 2026 02:13:39 +0000
Message-ID: <586993.patch.9c6609756c68@nixpkgs.nixlore.dev>
In-Reply-To: <586993@nixpkgs.nixlore.dev>
References: <586993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586993/commits/9c6609756c68c05cae17e0b38ef040f373d23f49
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 475e33047c43d86d6619b1c918035639659d6214)
---
 pkgs/by-name/tr/trayscale/package.nix | 32 +++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trayscale/package.nix b/pkgs/by-name/tr/trayscale/package.nix
index 8690a31a6b90..79bf0c46197d 100644
--- a/pkgs/by-name/tr/trayscale/package.nix
+++ b/pkgs/by-name/tr/trayscale/package.nix
@@ -10,20 +10,26 @@
   gobject-introspection,
   libadwaita,
   desktopToDarwinBundle,
+  symlinkJoin,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  graphene,
+  pango,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "trayscale";
-  version = "0.19.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "DeedleFake";
     repo = "trayscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I/HBbw/sRU8nL0Yp2ZA0QVo/0rvLwhdPeTigWfsusZE=";
+    hash = "sha256-8Wv+jLkGVpPfvEMVBpliOAJNG6/XVX93q3l9qIChVpg=";
   };
 
-  vendorHash = "sha256-sSYyEWSHKhmERmXJFUIRnTxvtwthyUnTl/SUqW0q52w=";
+  vendorHash = "sha256-bxiloB4cJHY45nMYczEToCExj3ZlvDKqA7yYAbgGmi4=";
 
   subPackages = [ "cmd/trayscale" ];
 
@@ -50,7 +56,10 @@ buildGo127Module (finalAttrs: {
   doCheck = false;
 
   postInstall = ''
-    sh ./dist.sh install $out
+    wrapProgram $out/bin/trayscale \
+      --set-default PUREGOTK_LIB_FOLDER ${finalAttrs.passthru.libraryPath}/lib
+
+    sh ./dist.sh install-data $out
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
@@ -58,6 +67,21 @@ buildGo127Module (finalAttrs: {
     gappsWrapperArgs+=(--prefix PATH : "${tailscale}/bin")
   '';
 
+  passthru = {
+    libraryPath = symlinkJoin {
+      name = "trayscale-puregotk-lib";
+      paths = [
+        cairo
+        gdk-pixbuf
+        glib.out
+        graphene
+        gtk4
+        libadwaita
+        pango.out
+      ];
+    };
+  };
+
   meta = {
     changelog = "https://github.com/DeedleFake/trayscale/releases/tag/${finalAttrs.src.rev}";
     description = "Unofficial GUI wrapper around the Tailscale CLI client";
