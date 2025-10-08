From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/99] python313Packages.dtw-python: modernize
Date: Wed, 08 Oct 2025 10:00:20 +0000
Message-ID: <449842.patch.aedfc5fdd279@nixpkgs.nixlore.dev>
In-Reply-To: <449842@nixpkgs.nixlore.dev>
References: <449842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449842/commits/aedfc5fdd279e33a89759e99e571fdd2c989f2ab
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtw-python/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dtw-python/default.nix b/pkgs/development/python-modules/dtw-python/default.nix
index 156f2fcb48ce..9a6640ddc396 100644
--- a/pkgs/development/python-modules/dtw-python/default.nix
+++ b/pkgs/development/python-modules/dtw-python/default.nix
@@ -9,15 +9,12 @@
   scipy,
   numpy,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "dtw-python";
   version = "1.7.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DynamicTimeWarping";
@@ -26,14 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-DaYqKvjbp2yjL0a5f+vkB4OFOCWqt+f1HUUfarbns3A=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     oldest-supported-numpy
     setuptools
     wheel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     scipy
     numpy
   ];
@@ -44,16 +41,17 @@ buildPythonPackage rec {
     appendToVar enabledTestPaths "$src/tests"
     cd $out
   '';
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "dtw" ];
 
   meta = with lib; {
     description = "Python port of R's Comprehensive Dynamic Time Warp algorithms package";
-    mainProgram = "dtw";
     homepage = "https://github.com/DynamicTimeWarping/dtw-python";
-    changelog = "https://github.com/DynamicTimeWarping/dtw-python/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/DynamicTimeWarping/dtw-python/blob/${src.tag}/CHANGELOG.md";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ mbalatsko ];
+    mainProgram = "dtw";
   };
 }
