From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambu-studio: 02.02.00.85 > 02.02.01.60
Date: Sat, 30 Aug 2025 05:59:42 +0000
Message-ID: <438521.patch.638b51e79b5a@nixpkgs.nixlore.dev>
In-Reply-To: <438521@nixpkgs.nixlore.dev>
References: <438521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438521/commits/638b51e79b5a56c61305465962da01972efeb29b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambu-studio/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index 5c01fe5613ba..6a0b15c2e750 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -54,15 +54,15 @@ let
         ];
       });
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bambu-studio";
-  version = "02.02.00.85";
+  version = "02.02.01.60";
 
   src = fetchFromGitHub {
     owner = "bambulab";
     repo = "BambuStudio";
-    tag = "v${version}";
-    hash = "sha256-JzZELCiP3Mmp3TWELG7lw3YioHgnsKCVxYaj9FAZobc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ttv0LwJ0GnDhmxofP7c3CJMawad8AhAToZFOvoK3Zow=";
   };
 
   nativeBuildInputs = [
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     opencv
   ]
   ++ lib.optionals withSystemd [ systemd ]
-  ++ checkInputs;
+  ++ finalAttrs.checkInputs;
 
   patches = [
     # Fix for webkitgtk linking
@@ -185,7 +185,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "PC Software for BambuLab's 3D printers";
     homepage = "https://github.com/bambulab/BambuStudio";
-    changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${version}";
+    changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       zhaofengli
@@ -194,4 +194,4 @@ stdenv.mkDerivation rec {
     mainProgram = "bambu-studio";
     platforms = lib.platforms.linux;
   };
-}
+})
