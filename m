From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.roadtx: 1.21.1 -> 1.22.0
Date: Thu, 11 Jun 2026 14:21:41 +0000
Message-ID: <530745.patch.d10f053978de@nixpkgs.nixlore.dev>
In-Reply-To: <530745@nixpkgs.nixlore.dev>
References: <530745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530745/commits/d10f053978de6f9384e573c61cb95495c638f8ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roadtx/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/roadtx/default.nix b/pkgs/development/python-modules/roadtx/default.nix
index 85e63038ab23..003c90868315 100644
--- a/pkgs/development/python-modules/roadtx/default.nix
+++ b/pkgs/development/python-modules/roadtx/default.nix
@@ -7,19 +7,21 @@
   requests,
   roadlib,
   selenium,
-  selenium-wire,
+  selenium-wire-roadtx,
   setuptools,
   signxml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "roadtx";
-  version = "1.21.1";
+  version = "1.22.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-UxyyvVWuRE/Uh7zUtSN6GdRdintNpFAHVQ+ufc+uFjU=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-2GIJAjLxOqy3E+5j1gnby8F5IAvdnChMT4Lfq5I5zeE=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +32,7 @@ buildPythonPackage rec {
     requests
     roadlib
     selenium
-    selenium-wire
+    selenium-wire-roadtx
     signxml
   ];
 
@@ -42,4 +44,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
