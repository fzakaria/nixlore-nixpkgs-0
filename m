From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: vlc: install makemkv bluray library
Date: Wed, 29 Apr 2026 23:22:56 +0000
Message-ID: <514890.patch.a1915a3e65b3@nixpkgs.nixlore.dev>
In-Reply-To: <514890@nixpkgs.nixlore.dev>
References: <514890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514890/commits/a1915a3e65b31344e4ca3eaf796f6c102c3d47e0
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix |  6 +++---
 pkgs/by-name/vl/vlc/package.nix       | 10 ++++++++--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 57183e0bf583..f32dc6936dea 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -7,7 +7,7 @@
   meson,
   ninja,
   withJava ? false,
-  jdk21_headless,
+  jdk21,
   jre21_minimal, # Newer JDK's depend on a release with a fix for https://code.videolan.org/videolan/libbluray/-/issues/46
   ant,
   stripJavaArchivesHook,
@@ -31,7 +31,7 @@ let
       "java.rmi"
       "java.xml"
     ];
-    jdk = jdk21_headless;
+    jdk = jdk21;
   };
 in
 stdenv.mkDerivation rec {
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ]
   ++ lib.optionals withJava [
-    jdk21_headless
+    jdk21
     ant
     stripJavaArchivesHook
   ];
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 77fa2e334641..b4ea322edff6 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -63,6 +63,7 @@
   libxml2,
   live555,
   lua5,
+  makemkv,
   ncurses,
   nix-update-script,
   perl,
@@ -92,6 +93,7 @@
   skins2Support ? !onlyLibVLC,
   waylandSupport ? true,
   withQt5 ? true,
+  withLibmmbd ? true,
 }:
 
 # chromecastSupport requires TCP port 8010 to be open for it to work.
@@ -99,7 +101,7 @@
 #   networking.firewall.allowedTCPPorts = [ 8010 ];
 
 let
-  inherit (lib) optionalString optionals;
+  inherit (lib) getLib optionalString optionals;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
@@ -219,7 +221,8 @@ stdenv.mkDerivation (finalAttrs: {
       qtx11extras
     ]
   )
-  ++ optionals (waylandSupport && withQt5) [ libsForQt5.qtwayland ];
+  ++ optionals (waylandSupport && withQt5) [ libsForQt5.qtwayland ]
+  ++ optionals withLibmmbd [ makemkv ];
   strictDeps = true;
 
   env = {
@@ -285,6 +288,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Given in EXTRA_DIST, but not in install-data target
   postInstall = ''
     cp -R share/hrtfs $out/share/vlc
+  ''
+  + optionalString withLibmmbd ''
+    cp ${getLib makemkv}/lib/libmmbd* $out/lib/vlc/plugins/access/
   '';
 
   preFixup = ''
