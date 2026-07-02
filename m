From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/39] python3Packages.rpy2: fix build
Date: Thu, 02 Jul 2026 11:07:17 +0000
Message-ID: <537770.patch.d451baced8dc@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/d451baced8dc08b8446f6231c295b9afadd25bf1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpy2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rpy2/default.nix b/pkgs/development/python-modules/rpy2/default.nix
index 053bceb0b9ab..cd506db94100 100644
--- a/pkgs/development/python-modules/rpy2/default.nix
+++ b/pkgs/development/python-modules/rpy2/default.nix
@@ -1,12 +1,11 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   fetchPypi,
   isPyPy,
   rpy2-rinterface,
   rpy2-robjects,
-  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-8ftGSc59FOk1EzCI3sl82ifrN858xxA4X4HcpVb+jJ8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     rpy2-rinterface
     rpy2-robjects
   ];
