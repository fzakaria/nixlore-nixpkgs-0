From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fairywren: 0-unstable-2024-06-10 -> 0-unstable-2026-02-08
Date: Sun, 08 Feb 2026 06:34:40 +0000
Message-ID: <488228.patch.b2662711b382@nixpkgs.nixlore.dev>
In-Reply-To: <488228@nixpkgs.nixlore.dev>
References: <488228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488228/commits/b2662711b38290e9f011312dfeff5956412c2c05
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fairywren/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 090ac2bd533f..b7191088a237 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -2,6 +2,10 @@
   lib,
   stdenvNoCC,
   fetchFromGitLab,
+  hicolor-icon-theme,
+  kdePackages,
+  papirus-icon-theme,
+  unstableGitUpdater,
   colorVariants ? [ ], # default: install all icons
 }:
 
@@ -18,15 +22,24 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2024-06-10";
+    version = "0-unstable-2026-02-08";
 
     src = fetchFromGitLab {
       owner = "aiyahm";
       repo = "FairyWren-Icons";
-      rev = "a86736cc9ff50af0ca59ef31c464da2f9e9da103";
-      hash = "sha256-IzTq45lMdlAt+mEb7gpp1hWKBUSeLWINK53Sv4RithI=";
+      rev = "66295dee92a34c01174ac7fa3ac7d677d60af32e";
+      hash = "sha256-6NK0+pggoezpBhOM+XxrzipT5Pv2vhSlwyEJ0M8WtBM=";
     };
 
+    propagatedBuildInputs = [
+      hicolor-icon-theme
+      kdePackages.breeze-icons
+      papirus-icon-theme
+    ];
+
+    dontDropIconThemeCache = true;
+    dontWrapQtApps = true;
+
     installPhase = ''
       runHook preInstall
       mkdir -p $out/share/icons
@@ -38,11 +51,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
 
     dontFixup = true;
 
+    passthru.updateScript = unstableGitUpdater { };
+
     meta = {
       description = "FairyWren Icon Set";
       homepage = "https://gitlab.com/aiyahm/FairyWren-Icons";
       maintainers = with lib.maintainers; [ iamanaws ];
       platforms = lib.platforms.all;
-      license = with lib.licenses; [ gpl3Plus ];
+      license = lib.licenses.gpl3Plus;
     };
   }
