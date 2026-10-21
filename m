From: "Chris B" <blue.iron1752@chrisb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trayscale: 0.19.0 -> 0.21.0
Date: Wed, 21 Oct 2026 19:13:55 +0000
Message-ID: <576958.patch.475e33047c43@nixpkgs.nixlore.dev>
In-Reply-To: <576958@nixpkgs.nixlore.dev>
References: <576958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576958/commits/475e33047c43d86d6619b1c918035639659d6214
X-GitHub-Login: ChrisW-B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
