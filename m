From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.iammeter: use source from GitHub
Date: Fri, 30 Oct 2026 09:24:28 +0000
Message-ID: <580895.patch.1545f23262e6@nixpkgs.nixlore.dev>
In-Reply-To: <580895@nixpkgs.nixlore.dev>
References: <580895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580895/commits/1545f23262e60d1ecc81d939434024564e2b3d05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/iammeter/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/iammeter/default.nix b/pkgs/development/python-modules/iammeter/default.nix
index 534d8a96ec8b..0823581008bb 100644
--- a/pkgs/development/python-modules/iammeter/default.nix
+++ b/pkgs/development/python-modules/iammeter/default.nix
@@ -2,7 +2,7 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   requests,
   setuptools,
   voluptuous,
@@ -13,9 +13,11 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-D6CIk0G5c8E7Fmiz/rb1blXh4Ryi3Ld6hF++14U1LyI=";
+  src = fetchFromGitHub {
+    owner = "lewei50";
+    repo = "iammeter_pip_lib";
+    tag = "v${version}";
+    hash = "sha256-DzqJ0F1KHu755IxcNW4GqhXg0CsfZEGJf34W3TbY5GA=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
@@ -35,7 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to work with the IamMeter API";
-    homepage = "https://pypi.org/project/iammeter/";
+    homepage = "https://github.com/lewei50/iammeter_pip_lib";
+    changelog = "https://github.com/lewei50/iammeter_pip_lib/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
