From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.isal: 1.8.0 -> 1.9.1
Date: Thu, 05 Nov 2026 12:18:17 +0000
Message-ID: <583598.patch.0b6c86facf74@nixpkgs.nixlore.dev>
In-Reply-To: <583598@nixpkgs.nixlore.dev>
References: <583598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583598/commits/0b6c86facf74eeaa08a968519d15f3d50ff935e3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pycompression/python-isal/blob/refs/tags/v1.9.1/CHANGELOG.rst
---
 pkgs/development/python-modules/isal/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/isal/default.nix b/pkgs/development/python-modules/isal/default.nix
index fc3c9a496209..0bba805ea707 100644
--- a/pkgs/development/python-modules/isal/default.nix
+++ b/pkgs/development/python-modules/isal/default.nix
@@ -15,16 +15,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "isal";
-  version = "1.8.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycompression";
     repo = "python-isal";
-    tag = "v${version}";
-    hash = "sha256-703uXty3a0N+yXfv/7nVIAnU7PaqMtNO0ScltNLJq3g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3FOIHzJVU2sqQuM8ZHOx/BNiy3CuxrElyRLGp5+TCwo=";
   };
 
   build-system = [
@@ -55,10 +55,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "isal" ];
 
   meta = {
-    changelog = "https://github.com/pycompression/python-isal/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/pycompression/python-isal/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Faster zlib and gzip compatible compression and decompression by providing python bindings for the isa-l library";
     homepage = "https://github.com/pycompression/python-isal";
     license = lib.licenses.psfl;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
