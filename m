From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python-box: 7.3.2 -> 7.4.1
Date: Tue, 04 Aug 2026 10:57:50 +0000
Message-ID: <549099.patch.1a281a2a6da7@nixpkgs.nixlore.dev>
In-Reply-To: <549099@nixpkgs.nixlore.dev>
References: <549099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549099/commits/1a281a2a6da7c4b33bc1fdf740f3ba00f91ff6fc
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Box 7.4.1 adds to_toon/from_toon converters backed by the optional toon_format encoder, which upstream
installs from git (requirements-test.txt) and which is not packaged in nixpkgs. Without it the five toon
round-trip tests raise BoxError("toon is unavailable on this system"), so they are disabled.

Changelog: https://github.com/cdgriffith/Box/blob/7.4.1/CHANGES.rst
Validation: nix-build -A python3Packages.python-box (153 passed, 6 deselected)
Reverse dependencies rebuilt: restfly, pyrosimple, comet-ml, pytenable
---
 pkgs/development/python-modules/python-box/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index 34bc19a85741..52d00408088d 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "python-box";
-  version = "7.3.2";
+  version = "7.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cdgriffith";
     repo = "Box";
     tag = version;
-    hash = "sha256-aVPjIoizqC0OcG5ziy/lvp/JsFSUvcLUqJ03mKViKFs=";
+    hash = "sha256-tzkTiuH9zBUFYXda6iv4Ohh72WBVcW/BykMS5W7BPPo=";
   };
 
   build-system = [
@@ -48,6 +48,10 @@ buildPythonPackage rec {
   disabledTests = [
     # ruamel 8.18.13 update changed white space rules
     "test_to_yaml_ruamel"
+    # Optional toon_format encoder is not packaged
+    "test_toon_strings"
+    "test_toon_files"
+    "test_toon_from_toon_with_box_args"
   ];
 
   pythonImportsCheck = [ "box" ];
