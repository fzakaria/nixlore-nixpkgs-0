From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 1.11.7 -> 1.11.8
Date: Thu, 01 Jan 2026 05:44:03 +0000
Message-ID: <475799.patch.c1a881c80676@nixpkgs.nixlore.dev>
In-Reply-To: <475799@nixpkgs.nixlore.dev>
References: <475799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475799/commits/c1a881c80676002ad0e029669a31efc3662497fa
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 490ff032cbd0..c5892c70c4b5 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  gamemode,
   gobject-introspection,
   icoextract,
   imagemagick,
@@ -18,18 +17,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "faugus-launcher";
-  version = "1.11.7";
+  version = "1.11.8";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = version;
-    hash = "sha256-ExvdbBZS70GfjzFkfStWrrS67lHgrzdOxsr0cabdm5M=";
+    hash = "sha256-VgafXX8EuX0WOpG0cxBNlUdLL4HrrcpdblpCMxka2ms=";
   };
 
   nativeBuildInputs = [
     gobject-introspection
+    meson
+    ninja
     wrapGAppsHook3
   ];
 
@@ -37,11 +38,6 @@ python3Packages.buildPythonApplication rec {
     libayatana-appindicator
   ];
 
-  build-system = [
-    meson
-    ninja
-  ];
-
   dependencies = with python3Packages; [
     filelock
     pillow
@@ -60,9 +56,7 @@ python3Packages.buildPythonApplication rec {
 
     substituteInPlace faugus_run.py \
       --replace-fail "PathManager.find_binary('faugus-components')" "'$out/bin/.faugus-components-wrapped'" \
-      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'" \
-      --replace-fail "PathManager.find_library('libgamemode.so.0')" "'${lib.getLib gamemode}/lib/libgamemode.so.0'" \
-      --replace-fail "PathManager.find_library('libgamemodeauto.so.0')" "'${lib.getLib gamemode}/lib/libgamemodeauto.so.0'"
+      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'"
   '';
 
   dontWrapGApps = true;
