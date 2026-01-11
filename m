From: =?utf-8?q?Nam_Kh=C3=A1nh?= <102988626+IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logisim-evolution: Add updateScript
Date: Sun, 11 Jan 2026 15:13:54 +0000
Message-ID: <479053.patch.70077087166d@nixpkgs.nixlore.dev>
In-Reply-To: <479053@nixpkgs.nixlore.dev>
References: <479053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479053/commits/70077087166da33129c56b7274200d8decbefa0f
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logisim-evolution/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
index f4bb5aa5b950..b51f73cfb6f4 100644
--- a/pkgs/by-name/lo/logisim-evolution/package.nix
+++ b/pkgs/by-name/lo/logisim-evolution/package.nix
@@ -8,11 +8,13 @@
   makeDesktopItem,
   desktopToDarwinBundle,
   unzip,
+  gitUpdater,
 }:
 
 let
+  repourl = "https://github.com/logisim-evolution/logisim-evolution";
   icon = fetchurl {
-    url = "https://github.com/logisim-evolution/logisim-evolution/raw/9e0afa3cd6a8bfa75dab61830822cde83c70bb4b/artwork/logisim-evolution-icon.svg";
+    url = "${repourl}/raw/9e0afa3cd6a8bfa75dab61830822cde83c70bb4b/artwork/logisim-evolution-icon.svg";
     hash = "sha256-DNRimhNFt6jLdjqv7o2cNz38K6XnevxD0rGymym3xBs=";
   };
 in
@@ -21,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "4.1.0";
 
   src = fetchurl {
-    url = "https://github.com/logisim-evolution/logisim-evolution/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
+    url = "${repourl}/releases/download/v${finalAttrs.version}/logisim-evolution-${finalAttrs.version}-all.jar";
     hash = "sha256-/mOGoyF6WRvMMRpO2knh9Do4m0md09D29A80T8hfJXc=";
   };
   dontUnpack = true;
@@ -58,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    url = repourl;
+  };
+
   meta = {
     changelog = "https://github.com/logisim-evolution/logisim-evolution/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/logisim-evolution/logisim-evolution";
