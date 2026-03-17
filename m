From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.magicgui: move QT deps to optional-dependendencies
Date: Tue, 17 Mar 2026 08:11:46 +0000
Message-ID: <500663.patch.baf4c6c6520b@nixpkgs.nixlore.dev>
In-Reply-To: <500663@nixpkgs.nixlore.dev>
References: <500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500663/commits/baf4c6c6520b2e96c4296b7c09949e9f52d14a63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3604dbf0378049a856eb99a173e0f62982a6336)
---
 pkgs/development/python-modules/magicgui/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/magicgui/default.nix b/pkgs/development/python-modules/magicgui/default.nix
index 1a9b0e2ab9fb..fc8f6233ea27 100644
--- a/pkgs/development/python-modules/magicgui/default.nix
+++ b/pkgs/development/python-modules/magicgui/default.nix
@@ -8,6 +8,9 @@
   napari, # a reverse-dependency, for tests
   psygnal,
   pyside2,
+  pyside6,
+  pyqt6,
+  pyqt5,
   pytestCheckHook,
   pythonOlder,
   superqt,
@@ -36,11 +39,17 @@ buildPythonPackage rec {
   dependencies = [
     typing-extensions
     superqt
-    pyside2
     psygnal
     docstring-parser
   ];
 
+  optional-dependencies = {
+    pyside2 = [ pyside2 ];
+    pyside6 = [ pyside6 ];
+    pyqt6 = [ pyqt6 ];
+    pyqt5 = [ pyqt5 ];
+  };
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   doCheck = false; # Reports "Fatal Python error"
