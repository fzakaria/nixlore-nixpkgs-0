From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] safeeyes: cleanup
Date: Thu, 16 Oct 2025 20:56:32 +0000
Message-ID: <452727.patch.5fd15d2480c0@nixpkgs.nixlore.dev>
In-Reply-To: <452727@nixpkgs.nixlore.dev>
References: <452727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452727/commits/5fd15d2480c0e35842d11635daebe37b62d73176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safeeyes/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index 69e6d015ac24..f3170d96e093 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
   alsa-utils,
   gobject-introspection,
@@ -17,7 +17,7 @@
   nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "safeeyes";
   version = "3.2.0";
   pyproject = true;
@@ -38,9 +38,9 @@ python3.pkgs.buildPythonApplication rec {
     libnotify
   ];
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     babel
     psutil
     xlib
@@ -49,7 +49,7 @@ python3.pkgs.buildPythonApplication rec {
     packaging
   ];
 
-  optional-dependencies = with python3.pkgs; {
+  optional-dependencies = with python3Packages; {
     healthstats = [ croniter ];
     wayland = [ pywayland ];
   };
@@ -85,8 +85,13 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = {
     homepage = "http://slgobinath.github.io/SafeEyes";
-    description = "Protect your eyes from eye strain using this simple and beautiful, yet extensible break reminder. A Free and Open Source Linux alternative to EyeLeo";
-    license = lib.licenses.gpl3;
+    description = "Break reminder to prevent eye strain";
+    longDescription = ''
+      Protect your eyes from eye strain using this simple and
+      beautiful, yet extensible break reminder.  Free GNU/Linux
+      alternative to EyeLeo.
+    '';
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "safeeyes";
   };
