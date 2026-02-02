From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gruppled-{black,white}-cursors: refactor & move to pkgs/by-name
Date: Mon, 02 Feb 2026 02:14:39 +0000
Message-ID: <486128.patch.a45bda03ad90@nixpkgs.nixlore.dev>
In-Reply-To: <486128@nixpkgs.nixlore.dev>
References: <486128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486128/commits/a45bda03ad90e741d0422d54dbc1bf629286ccfc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this changes the pname this unfortunately creates 2 rebuilds
---
 .../gr/gruppled-black-cursors/package.nix     | 35 +++++++++++++++++++
 pkgs/data/icons/gruppled-cursors/default.nix  | 30 ----------------
 pkgs/top-level/all-packages.nix               |  6 ++--
 3 files changed, 37 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/gr/gruppled-black-cursors/package.nix
 delete mode 100644 pkgs/data/icons/gruppled-cursors/default.nix

diff --git a/pkgs/by-name/gr/gruppled-black-cursors/package.nix b/pkgs/by-name/gr/gruppled-black-cursors/package.nix
new file mode 100644
index 000000000000..bd0052da29e9
--- /dev/null
+++ b/pkgs/by-name/gr/gruppled-black-cursors/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  theme ? "black",
+}:
+
+assert lib.asserts.assertOneOf "theme" theme [
+  "black"
+  "white"
+];
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gruppled-${theme}-cursors";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "nim65s";
+    repo = "gruppled-cursors";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ejlgdogjIYevZvB23si6bEeU6qY7rWXflaUyVk5MzqU=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/icons/gruppled_${theme}
+    cp -r gruppled_${theme}/{cursors,index.theme} $out/share/icons/gruppled_${theme}
+  '';
+
+  meta = {
+    description = "Gruppled ${lib.toSentenceCase theme} Cursors theme";
+    homepage = "https://github.com/nim65s/gruppled-cursors";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/data/icons/gruppled-cursors/default.nix b/pkgs/data/icons/gruppled-cursors/default.nix
deleted file mode 100644
index f03313de4e77..000000000000
--- a/pkgs/data/icons/gruppled-cursors/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  stdenvNoCC,
-  fetchFromGitHub,
-  theme,
-  lib,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "gruppled-cursors";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "nim65s";
-    repo = "gruppled-cursors";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ejlgdogjIYevZvB23si6bEeU6qY7rWXflaUyVk5MzqU=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/icons/${theme}
-    cp -r ${theme}/{cursors,index.theme} $out/share/icons/${theme}
-  '';
-
-  meta = {
-    description = "Gruppled Cursors theme";
-    homepage = "https://github.com/nim65s/gruppled-cursors";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ nim65s ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0acf541c941a..15e732a048f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9658,21 +9658,19 @@ with pkgs;
 
   inherit
     ({
-      gruppled-black-cursors = callPackage ../data/icons/gruppled-cursors { theme = "gruppled_black"; };
       gruppled-black-lite-cursors = callPackage ../data/icons/gruppled-lite-cursors {
         theme = "gruppled_black_lite";
       };
-      gruppled-white-cursors = callPackage ../data/icons/gruppled-cursors { theme = "gruppled_white"; };
       gruppled-white-lite-cursors = callPackage ../data/icons/gruppled-lite-cursors {
         theme = "gruppled_white_lite";
       };
     })
-    gruppled-black-cursors
     gruppled-black-lite-cursors
-    gruppled-white-cursors
     gruppled-white-lite-cursors
     ;
 
+  gruppled-white-cursors = gruppled-black-cursors.override { theme = "white"; };
+
   iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix { });
 
   /**
