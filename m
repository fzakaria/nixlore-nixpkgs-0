From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dissect-extfs: remove disabled
Date: Wed, 26 Nov 2025 14:51:23 +0000
Message-ID: <465279.patch.6cae859143f5@nixpkgs.nixlore.dev>
In-Reply-To: <465279@nixpkgs.nixlore.dev>
References: <465279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465279/commits/6cae859143f5408b41c0e7ef101fab1ad4811ca7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/dissect-extfs/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-extfs/default.nix b/pkgs/development/python-modules/dissect-extfs/default.nix
index dd4623e4dce7..14c42c9cb177 100644
--- a/pkgs/development/python-modules/dissect-extfs/default.nix
+++ b/pkgs/development/python-modules/dissect-extfs/default.nix
@@ -7,15 +7,12 @@
   setuptools,
   setuptools-scm,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "dissect-extfs";
   version = "3.15";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.12";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
@@ -24,12 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-Ffm4AT5PLqlIOq6kxPcwqzRHNXP0tQ5tvkMS7dv9fZ4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dissect-cstruct
     dissect-util
   ];
