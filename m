From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.capstone: modernize
Date: Sat, 24 Oct 2026 09:27:14 +0000
Message-ID: <578227.patch.fd98d76765b4@nixpkgs.nixlore.dev>
In-Reply-To: <578227@nixpkgs.nixlore.dev>
References: <578227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578227/commits/fd98d76765b4241ed22fbc40591270472a44ec1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/capstone/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
index 7d734da98a29..eaa600be1ba1 100644
--- a/pkgs/development/python-modules/capstone/default.nix
+++ b/pkgs/development/python-modules/capstone/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "capstone";
   version = lib.getVersion capstone;
-  format = "setuptools";
+  pyproject = true;
 
   src = capstone.src;
   sourceRoot = "${src.name}/bindings/python";
@@ -29,7 +29,9 @@ buildPythonPackage rec {
     "macosx_11_0"
   ];
 
-  propagatedBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  dependencies = [ setuptools ];
 
   checkPhase = ''
     mv capstone capstone.hidden
@@ -40,9 +42,9 @@ buildPythonPackage rec {
   '';
 
   meta = {
+    description = "Python bindings for Capstone disassembly engine";
     homepage = "http://www.capstone-engine.org/";
     license = lib.licenses.bsdOriginal;
-    description = "Python bindings for Capstone disassembly engine";
     maintainers = with lib.maintainers; [
       bennofs
       ris
