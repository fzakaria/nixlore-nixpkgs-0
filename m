From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] Build ponytail
Date: Sun, 28 Sep 2025 16:07:52 +0000
Message-ID: <446934.patch.582476aa1855@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/582476aa1855a1aaf7fe4c4e192523b2f4aa4c0b
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-ponytail-daemon/package.nix      | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
index 71ee2dc79c56..1153e3a47bc1 100644
--- a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
@@ -1,34 +1,43 @@
 {
   stdenv,
   lib,
-  fetchFromSourcehut,
+  fetchFromGitLab,
   meson,
   ninja,
   pkg-config,
-  wrapQtAppsHook,
-  qtbase,
+  glib,
+  systemd,
+  libei,
+  libxkbcommon,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-ponytail-daemon";
-  version = "1.0.1";
+  version = "0.0.11";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "ofourdan";
     repo = "gnome-ponytail-daemon";
     rev = "9dd3bda1816de216219232b8f6baec9f2d423ec6";
-    hash = "";
+    hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
   };
 
+   mesonFlags = [
+    "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    wrapQtAppsHook
   ];
 
   buildInputs = [
+    glib
+    systemd
+    libei
+    libxkbcommon
   ];
 
   meta = with lib; {
@@ -36,7 +45,6 @@ stdenv.mkDerivation rec {
     mainProgram = "gnome-ponytail-daemo";
     homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
     license = licenses.gpl2Plus;
-    platforms = qtbase.meta.platforms;
     maintainers = with maintainers; [ ];
   };
 }
