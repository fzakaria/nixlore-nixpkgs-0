From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-jxl-plugin: enable tests
Date: Mon, 31 Aug 2026 20:23:11 +0000
Message-ID: <558532.patch.b3df68f214aa@nixpkgs.nixlore.dev>
In-Reply-To: <558532@nixpkgs.nixlore.dev>
References: <558532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558532/commits/b3df68f214aac12c6e7cd5dbaa0b3c6530f2bcdd
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pillow-jxl-plugin/default.nix      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
index 395cb68d412c..c5baea6da8cf 100644
--- a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
+++ b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
@@ -9,6 +9,8 @@
   packaging,
   pillow,
   numpy,
+  openexr,
+  pyexiv2,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -44,13 +46,18 @@ buildPythonPackage (finalAttrs: {
     pillow
   ];
 
-  doCheck = false;
-
   nativeCheckInputs = [
     pytestCheckHook
     numpy
+    openexr
+    pyexiv2
   ];
 
+  # Remove source so tests don't try to import from it
+  preCheck = ''
+    rm -r pillow_jxl
+  '';
+
   pythonImportsCheck = [
     "pillow_jxl"
   ];
