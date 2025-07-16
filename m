From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urh: modernize
Date: Wed, 16 Jul 2025 19:56:27 +0000
Message-ID: <425892.patch.9b3860ff4854@nixpkgs.nixlore.dev>
In-Reply-To: <425892@nixpkgs.nixlore.dev>
References: <425892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425892/commits/9b3860ff48544505b294cd70ffa316ef7ac729f7
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 869cb105daab..d38d294d11bf 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -20,7 +20,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "urh";
   version = "2.9.8-unstable-2025-07-07";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jopohl";
@@ -29,6 +29,8 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-MjgEa33geZ8Icn7H/Zxvux6rMnSOFcMuwG5n/5cwuMI=";
   };
 
+  build-system = [ python3Packages.setuptools ];
+
   nativeBuildInputs = [
     qt5.wrapQtAppsHook
     wrapGAppsHook3
@@ -46,7 +48,7 @@ python3Packages.buildPythonApplication rec {
     ++ lib.optional USRPSupport uhd
     ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     pyqt5
     numpy
     psutil
@@ -87,11 +89,11 @@ python3Packages.buildPythonApplication rec {
     install -Dm644 data/icons/appicon.png $out/share/pixmaps/urh.png
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/jopohl/urh";
     description = "Universal Radio Hacker: investigate wireless protocols like a boss";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ fpletz ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ fpletz ];
   };
 }
