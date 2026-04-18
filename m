From: "Emiliano Panaro" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] revpdf-editor: fix formatting
Date: Sat, 18 Apr 2026 22:17:04 +0000
Message-ID: <511247.patch.176438dc95a6@nixpkgs.nixlore.dev>
In-Reply-To: <511247@nixpkgs.nixlore.dev>
References: <511247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511247/commits/176438dc95a6629d42865e7230871b29f298e29f
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revpdf-editor/package.nix | 29 +++++++++++++++--------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
index d5821a5def2f..e8651bf5a36f 100644
--- a/pkgs/by-name/re/revpdf-editor/package.nix
+++ b/pkgs/by-name/re/revpdf-editor/package.nix
@@ -1,24 +1,33 @@
 # /etc/nixos/pkgs/revpdf-editor/default.nix
-{ lib, appimageTools, fetchurl }:
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
 
 appimageTools.wrapType2 rec {
-  pname   = "revpdf-editor";
+  pname = "revpdf-editor";
   version = "1.0";
 
   src = fetchurl {
-    url    = "https://github.com/Pawandeep-prog/revpdf-release/raw/refs/heads/main/linux/revpdf_editor-x86_64.AppImage";
+    url = "https://github.com/Pawandeep-prog/revpdf-release/raw/refs/heads/main/linux/revpdf_editor-x86_64.AppImage";
     sha256 = "sha256-s9po8Ml2guA3e70aTvT/A2wlCTKyB8lkxGOVfFjSh/s=";
   };
 
-  extraPkgs = pkgs: with pkgs; [
-    libepoxy gtk3 glib gdk-pixbuf libGL
-  ];
+  extraPkgs =
+    pkgs: with pkgs; [
+      libepoxy
+      gtk3
+      glib
+      gdk-pixbuf
+      libGL
+    ];
 
   meta = with lib; {
     description = "PDF editor";
-    homepage    = "https://revpdf.com";
-    license     = licenses.unfree; # o la licenza corretta
-    platforms   = [ "x86_64-linux" ];
-    maintainers = [ maintainers.e1618033]; # solo se contribuisci a nixpkgs
+    homepage = "https://revpdf.com";
+    license = licenses.unfree; # o la licenza corretta
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.e1618033 ]; # solo se contribuisci a nixpkgs
   };
 }
