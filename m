From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marwaita-icons: fix build, migrate to by-name, use finalAttrs
Date: Tue, 13 Jan 2026 02:42:12 +0000
Message-ID: <479554.patch.f7978318edfb@nixpkgs.nixlore.dev>
In-Reply-To: <479554@nixpkgs.nixlore.dev>
References: <479554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479554/commits/f7978318edfb7e4fd9a5cb425ae35475589ac0b7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to finalAttrs form in mkDerivation for consistency with by-name.
- Use `tag = version` instead of `rev = version` to follow upstream tag naming.
- Replace deprecated `breeze-icons` argument with `kdePackages.breeze-icons`.
- Remove unused breeze-icons argument from callPackage.
- Drop top-level `marwaita-icons` attribute now that the package lives fully
  under pkgs/by-name.
---
 pkgs/by-name/ma/marwaita-icons/package.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix            |  4 ----
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
index 531468767b44..641afa0db689 100644
--- a/pkgs/by-name/ma/marwaita-icons/package.nix
+++ b/pkgs/by-name/ma/marwaita-icons/package.nix
@@ -3,19 +3,19 @@
   stdenvNoCC,
   fetchFromGitHub,
   gtk3,
-  breeze-icons,
   hicolor-icon-theme,
   pantheon,
+  kdePackages,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "marwaita-icons";
   version = "5.1";
 
   src = fetchFromGitHub {
     owner = "darkomarko42";
     repo = "marwaita-icons";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-UehujziT13kA9ltjyCvbSDTEpR8ISxoBpoLj22Zih8k=";
   };
 
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    breeze-icons
+    kdePackages.breeze-icons
     hicolor-icon-theme
     pantheon.elementary-icon-theme
   ];
@@ -55,4 +55,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.romildo ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7852dcfbe54..b9189014c82f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10111,10 +10111,6 @@ with pkgs;
   # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
   lohit-fonts = recurseIntoAttrs (callPackages ../data/fonts/lohit-fonts { });
 
-  marwaita-icons = callPackage ../by-name/ma/marwaita-icons/package.nix {
-    inherit (kdePackages) breeze-icons;
-  };
-
   mplus-outline-fonts = recurseIntoAttrs (callPackage ../data/fonts/mplus-outline-fonts { });
 
   noto-fonts-cjk-serif-static = callPackage ../by-name/no/noto-fonts-cjk-serif/package.nix {
