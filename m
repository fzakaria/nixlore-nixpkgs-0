From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.types-regex: migrate to finalAttrs
Date: Sun, 18 Jan 2026 23:38:50 +0000
Message-ID: <481469.patch.3f6f41c76687@nixpkgs.nixlore.dev>
In-Reply-To: <481469@nixpkgs.nixlore.dev>
References: <481469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481469/commits/3f6f41c766874056d2b470482bcb903a81bd6079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add doCheck
---
 .../python-modules/types-regex/default.nix      | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index 3853f855eb49..31474f561da8 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -5,24 +5,23 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "types-regex";
   version = "2026.1.15.20260116";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-cVGpvMW7+ez8z4M1xFGsqCBPWgmS4GIqr69IKHbO5Pc=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  pythonImportsCheck = [
-    "regex-stubs"
-  ];
+  pythonImportsCheck = [ "regex-stubs" ];
+
+  # Module has no tests
+  doCheck = false;
 
   meta = {
     description = "Typing stubs for regex";
@@ -30,4 +29,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dwoffinden ];
   };
-}
+})
