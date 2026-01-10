From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sequeler: 0.8.2 -> 0.9.0
Date: Sat, 10 Jan 2026 15:32:47 +0000
Message-ID: <478754.patch.3c2807dfa686@nixpkgs.nixlore.dev>
In-Reply-To: <478754@nixpkgs.nixlore.dev>
References: <478754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478754/commits/3c2807dfa6867ae32db6da864c58241d98f0bc8d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ellie-commons/sequeler/compare/v0.8.2...v0.9.0
---
 pkgs/by-name/se/sequeler/package.nix | 33 +++++++++++++---------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/se/sequeler/package.nix b/pkgs/by-name/se/sequeler/package.nix
index 7083159764a5..52b5d2a656c5 100644
--- a/pkgs/by-name/se/sequeler/package.nix
+++ b/pkgs/by-name/se/sequeler/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
+  gitUpdater,
   vala,
   meson,
   ninja,
@@ -10,13 +10,12 @@
   pantheon,
   gettext,
   wrapGAppsHook3,
-  python3,
   desktop-file-utils,
   gtk3,
   glib,
   libgee,
   libgda5,
-  gtksourceview,
+  gtksourceview4,
   libxml2,
   libsecret,
   libssh2,
@@ -31,13 +30,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "sequeler";
-  version = "0.8.2";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
-    owner = "Alecaddd";
+    owner = "ellie-commons";
     repo = "sequeler";
-    rev = "v${version}";
-    sha256 = "sha256-MsHHTYERe0v+u3KnVtx+jmJTKORJTJ7bNfJMZHV9Ly4=";
+    tag = "v${version}";
+    hash = "sha256-dFmR5SfzT/1UVwcnB3Y3kB1h0DapwN/2/KQAHiMpk/8=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +46,6 @@ stdenv.mkDerivation rec {
     vala
     gettext
     wrapGAppsHook3
-    python3
     desktop-file-utils
   ];
 
@@ -57,19 +55,18 @@ stdenv.mkDerivation rec {
     pantheon.granite
     libgee
     sqlGda
-    gtksourceview
+    gtksourceview4
     libxml2
     libsecret
     libssh2
   ];
 
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = gitUpdater {
+      # Upstream frequently tags these to fix flatpak builds, which are mostly irrelevant to us.
+      ignoredVersions = "-";
+      rev-prefix = "v";
+    };
   };
 
   meta = {
@@ -80,10 +77,10 @@ stdenv.mkDerivation rec {
       editor with language recognition, and visualize SELECT results in a
       Gtk.Grid Widget.
     '';
-    homepage = "https://github.com/Alecaddd/sequeler";
-    license = lib.licenses.gpl3;
+    homepage = "https://github.com/ellie-commons/sequeler";
+    license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.pantheon ];
     platforms = lib.platforms.linux;
-    mainProgram = "com.github.alecaddd.sequeler";
+    mainProgram = "io.github.ellie_commons.sequeler";
   };
 }
