From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysimplesoap: use finalAttrs
Date: Sat, 18 Jul 2026 22:13:33 +0000
Message-ID: <543346.patch.c504fe64e2e6@nixpkgs.nixlore.dev>
In-Reply-To: <543346@nixpkgs.nixlore.dev>
References: <543346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543346/commits/c504fe64e2e6e9d18b520ad763566bfe258c00bd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysimplesoap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysimplesoap/default.nix b/pkgs/development/python-modules/pysimplesoap/default.nix
index 371def0d12de..db5c14113c7f 100644
--- a/pkgs/development/python-modules/pysimplesoap/default.nix
+++ b/pkgs/development/python-modules/pysimplesoap/default.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysimplesoap";
   version = "1.16.2";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     pname = "PySimpleSOAP";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-sbv00NCt/5tlIZfWGqG3ZzGtYYhJ4n0o/lyyUJFtZ+E=";
   };
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
         args:
         fetchDebianPatch (
           {
-            inherit pname version;
+            inherit (finalAttrs) pname version;
             debianRevision = "5";
           }
           // args
@@ -74,4 +74,4 @@ buildPythonPackage rec {
     #  so co-maintainers would be welcome.
     maintainers = [ lib.maintainers.nicoo ];
   };
-}
+})
