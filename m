From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ansicolors: modernize
Date: Thu, 04 Jun 2026 12:25:26 +0000
Message-ID: <527949.patch.84ba23bef96b@nixpkgs.nixlore.dev>
In-Reply-To: <527949@nixpkgs.nixlore.dev>
References: <527949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527949/commits/84ba23bef96b09bb58c1fe1fcf02d1f9e2ca9676
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansicolors/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ansicolors/default.nix b/pkgs/development/python-modules/ansicolors/default.nix
index af1bd62df511..335f6e6fe4a4 100644
--- a/pkgs/development/python-modules/ansicolors/default.nix
+++ b/pkgs/development/python-modules/ansicolors/default.nix
@@ -6,15 +6,15 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ansicolors";
   version = "1.1.8";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     extension = "zip";
-    sha256 = "99f94f5e3348a0bcd43c82e5fc4414013ccc19d70bd939ad71e0133ce9c372e0";
+    hash = "sha256-mflPXjNIoLzUPILl/EQUATzMGdcL2TmtceATPOnDcuA=";
   };
 
   build-system = [ setuptools ];
@@ -25,10 +25,12 @@ buildPythonPackage rec {
     py.test
   '';
 
+  pythonImportsCheck = [ "colors" ];
+
   meta = {
     homepage = "https://github.com/verigak/colors/";
     description = "ANSI colors for Python";
     license = lib.licenses.isc;
     maintainers = [ ];
   };
-}
+})
