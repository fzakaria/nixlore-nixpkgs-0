From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-gtk-theme: improve readability
Date: Sat, 01 Aug 2026 13:22:07 +0000
Message-ID: <548090.patch.9ee6d0cfd18b@nixpkgs.nixlore.dev>
In-Reply-To: <548090@nixpkgs.nixlore.dev>
References: <548090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548090/commits/9ee6d0cfd18b6ead153bdfa06002673ca35d216a
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-gtk-theme/package.nix | 36 +++++++++-----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
index 291ff8b304b3..80eeceb24c3c 100644
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
@@ -13,9 +13,8 @@
 
 let
   pname = "fluent-gtk-theme";
-in
-lib.checkListOfEnum "${pname}: theme variants"
-  [
+
+  checkThemes = lib.checkListOfEnum "${pname}: theme variants" [
     "default"
     "purple"
     "pink"
@@ -26,34 +25,31 @@ lib.checkListOfEnum "${pname}: theme variants"
     "teal"
     "grey"
     "all"
-  ]
-  themeVariants
-  lib.checkListOfEnum
-  "${pname}: color variants"
-  [
+  ] themeVariants;
+
+  checkColors = lib.checkListOfEnum "${pname}: color variants" [
     "standard"
     "light"
     "dark"
-  ]
-  colorVariants
-  lib.checkListOfEnum
-  "${pname}: size variants"
-  [
+  ] colorVariants;
+
+  checkSizes = lib.checkListOfEnum "${pname}: size variants" [
     "standard"
     "compact"
-  ]
-  sizeVariants
-  lib.checkListOfEnum
-  "${pname}: tweaks"
-  [
+  ] sizeVariants;
+
+  checkTweaks = lib.checkListOfEnum "${pname}: tweaks" [
     "solid"
     "float"
     "round"
     "blur"
     "noborder"
     "square"
-  ]
-  tweaks
+  ] tweaks;
+
+  checkAll = checkThemes checkColors checkSizes checkTweaks;
+in
+checkAll
 
   stdenvNoCC.mkDerivation
   (finalAttrs: {
