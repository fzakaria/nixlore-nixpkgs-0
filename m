From: "lwb" <lwb-2021@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beauty-line-icon-theme: 0.0.4 -> 2.4
Date: Sat, 20 Sep 2025 13:54:03 +0000
Message-ID: <444643.patch.58161f2f17b5@nixpkgs.nixlore.dev>
In-Reply-To: <444643@nixpkgs.nixlore.dev>
References: <444643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444643/commits/58161f2f17b552ab55dd803e073872c3104cf72f
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/beauty-line-icon-theme/default.nix  | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
index d1bea8dfd6bd..af4c09e9adff 100644
--- a/pkgs/data/icons/beauty-line-icon-theme/default.nix
+++ b/pkgs/data/icons/beauty-line-icon-theme/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitHub,
+  fetchFromGitLab,
   breeze-icons,
   gtk3,
   gnome-icon-theme,
@@ -13,20 +13,15 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "BeautyLine";
-  version = "0.0.4";
+  version = "2.4";
 
-  src = fetchFromGitHub {
-    owner = "gvolpe";
-    repo = pname;
-    rev = version;
-    sparseCheckout = [
-      "BeautyLine-V3"
-    ];
-    hash = "sha256-IkkypAj250+OXbf19TampCnqYsSbJVIjeYlxJoyhpzk=";
+  src = fetchFromGitLab {
+    owner = "garuda-linux";
+    repo = "themes-and-settings/artwork/beautyline";
+    rev = "0df6f5df71c19496f9a873f8a52fbb5e84e95b12";
+    hash = "sha256-SsYW4H1qam7kQJ3E4/vHJJOv2E4Pdk3itGncWa6YTqw=";
   };
 
-  sourceRoot = "${src.name}/BeautyLine-V3";
-
   nativeBuildInputs = [
     jdupes
     gtk3
@@ -63,6 +58,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.gnome-look.org/p/1425426/";
     platforms = platforms.linux;
     license = [ licenses.publicDomain ];
-    maintainers = with maintainers; [ gvolpe ];
+    maintainers = with maintainers; [ lwb-2021 ];
   };
 }
