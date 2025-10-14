From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-themes-extra: modernize derivation
Date: Tue, 14 Oct 2025 22:53:10 +0000
Message-ID: <452092.patch.609e1228d900@nixpkgs.nixlore.dev>
In-Reply-To: <452092@nixpkgs.nixlore.dev>
References: <452092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452092/commits/609e1228d9000f19cd0b3049c286a180d93677cb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-themes-extra/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-themes-extra/package.nix b/pkgs/by-name/gn/gnome-themes-extra/package.nix
index a29123777bef..a24e2d4962e0 100644
--- a/pkgs/by-name/gn/gnome-themes-extra/package.nix
+++ b/pkgs/by-name/gn/gnome-themes-extra/package.nix
@@ -14,18 +14,18 @@
   hicolor-icon-theme,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-themes-extra";
   version = "3.28";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-themes-extra/${lib.versions.majorMinor version}/gnome-themes-extra-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-themes-extra/${lib.versions.majorMinor finalAttrs.version}/gnome-themes-extra-${finalAttrs.version}.tar.xz";
     hash = "sha256-fEugv/AB8G2Jg8/BBa2qxC3x0SZ6JZF5ingLrFV6WBk=";
   };
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gnome-themes-extra";
     };
   };
 
@@ -58,8 +58,8 @@ stdenv.mkDerivation rec {
     gtk-update-icon-cache "$out"/share/icons/HighContrast
   '';
 
-  meta = with lib; {
-    platforms = platforms.unix;
-    teams = [ teams.gnome ];
+  meta = {
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.gnome ];
   };
-}
+})
