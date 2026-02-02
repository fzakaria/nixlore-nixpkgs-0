From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gruppled-{black,white}-lite-cursors: refactor & move to pkgs/by-name
Date: Mon, 02 Feb 2026 02:14:40 +0000
Message-ID: <486128.patch.5394d89bb17a@nixpkgs.nixlore.dev>
In-Reply-To: <486128@nixpkgs.nixlore.dev>
References: <486128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486128/commits/5394d89bb17ac4bfe22d434ccb6ae5baa11cb6ef
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this changes the pname this unfortunately creates 2 rebuilds
---
 .../gruppled-black-lite-cursors/package.nix   | 35 +++++++++++++++++++
 .../icons/gruppled-lite-cursors/default.nix   | 30 ----------------
 pkgs/top-level/all-packages.nix               | 14 +-------
 3 files changed, 36 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix
 delete mode 100644 pkgs/data/icons/gruppled-lite-cursors/default.nix

diff --git a/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix b/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix
new file mode 100644
index 000000000000..bbac2df3d287
--- /dev/null
+++ b/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix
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
+  pname = "gruppled-${theme}-lite-cursors";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "nim65s";
+    repo = "gruppled-lite-cursors";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-adCXYu8v6mFKXubVQb/RCZXS87//YgixQp20kMt7KT8=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/icons/gruppled_${theme}_lite
+    cp -r gruppled_${theme}_lite/{cursors,index.theme} $out/share/icons/gruppled_${theme}_lite
+  '';
+
+  meta = {
+    description = "Gruppled ${lib.toSentenceCase theme} Lite Cursors theme";
+    homepage = "https://github.com/nim65s/gruppled-lite-cursors";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/data/icons/gruppled-lite-cursors/default.nix b/pkgs/data/icons/gruppled-lite-cursors/default.nix
deleted file mode 100644
index 9b1b6b073302..000000000000
--- a/pkgs/data/icons/gruppled-lite-cursors/default.nix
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
-  pname = "gruppled-lite-cursors";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "nim65s";
-    repo = "gruppled-lite-cursors";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-adCXYu8v6mFKXubVQb/RCZXS87//YgixQp20kMt7KT8=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/icons/${theme}
-    cp -r ${theme}/{cursors,index.theme} $out/share/icons/${theme}
-  '';
-
-  meta = {
-    description = "Gruppled Lite Cursors theme";
-    homepage = "https://github.com/nim65s/gruppled-lite-cursors";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ nim65s ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15e732a048f1..b22dbbe0c395 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9656,20 +9656,8 @@ with pkgs;
 
   spacx-gtk-theme = callPackage ../data/themes/gtk-theme-framework { theme = "spacx"; };
 
-  inherit
-    ({
-      gruppled-black-lite-cursors = callPackage ../data/icons/gruppled-lite-cursors {
-        theme = "gruppled_black_lite";
-      };
-      gruppled-white-lite-cursors = callPackage ../data/icons/gruppled-lite-cursors {
-        theme = "gruppled_white_lite";
-      };
-    })
-    gruppled-black-lite-cursors
-    gruppled-white-lite-cursors
-    ;
-
   gruppled-white-cursors = gruppled-black-cursors.override { theme = "white"; };
+  gruppled-white-lite-cursors = gruppled-black-lite-cursors.override { theme = "white"; };
 
   iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix { });
 
