From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wike: 3.1.1 -> 3.1.3; refactor
Date: Sun, 16 Nov 2025 02:41:44 +0000
Message-ID: <462121.patch.8384a02b8625@nixpkgs.nixlore.dev>
In-Reply-To: <462121@nixpkgs.nixlore.dev>
References: <462121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462121/commits/8384a02b862545920f657a63590d019db3adeff1
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wike/package.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index 130c0bd46ebb..c6864bfc8d79 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   meson,
   ninja,
   pkg-config,
-  pkgsCross,
   appstream-glib,
   desktop-file-utils,
   gobject-introspection,
@@ -19,16 +18,16 @@
   nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "wike";
-  version = "3.1.1";
-  format = "other";
+  version = "3.1.3";
+  pyproject = false; # built with meson
 
   src = fetchFromGitHub {
     owner = "hugolabe";
     repo = "Wike";
-    rev = version;
-    hash = "sha256-Unw+r8NlfaSn/UCtdnkCCsC6xM33Qy6hQdUg/4bIG+I=";
+    tag = version;
+    hash = "sha256-+N9yhzIErFc0z/2JqEtit02GZKqo11viGCLoyQxtxBU=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +49,7 @@ python3.pkgs.buildPythonApplication rec {
     webkitgtk_6_0
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     requests
     pygobject3
   ];
@@ -64,17 +63,16 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   passthru = {
-    tests.cross = pkgsCross.aarch64-multiplatform.wike;
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Wikipedia Reader for the GNOME Desktop";
     homepage = "https://github.com/hugolabe/Wike";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ samalws ];
-    teams = [ teams.gnome-circle ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ samalws ];
+    teams = [ lib.teams.gnome-circle ];
     mainProgram = "wike";
   };
 }
