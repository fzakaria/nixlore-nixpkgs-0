From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/64] python3Packages.pytz: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:16 +0000
Message-ID: <572090.patch.a6fd9a2686a1@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/a6fd9a2686a15bc2ffca0e4b2ceb9c9fe1ae790b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytz/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytz/default.nix b/pkgs/development/python-modules/pytz/default.nix
index 3e7ff7322381..e964418374f9 100644
--- a/pkgs/development/python-modules/pytz/default.nix
+++ b/pkgs/development/python-modules/pytz/default.nix
@@ -7,13 +7,14 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytz";
   version = "2026.3.post1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "pytz";
+    inherit (finalAttrs) version;
     hash = "sha256-IhHT/Pmnl9NAXKyWrH9h2A5qZE9yozCWBygv6KIBDF0=";
   };
 
@@ -27,9 +28,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [
-    "-s"
-    "pytz/tests"
+  unittestFlags = [
+    "--start-directory=pytz/tests"
   ];
 
   pythonImportsCheck = [ "pytz" ];
@@ -44,4 +44,4 @@ buildPythonPackage rec {
       jherland
     ];
   };
-}
+})
