From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greenlet: enable structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 16:13:48 +0000
Message-ID: <571790.patch.0da5b2e473d7@nixpkgs.nixlore.dev>
In-Reply-To: <571790@nixpkgs.nixlore.dev>
References: <571790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571790/commits/0da5b2e473d7527323e656d6bc39c2661423e7dd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greenlet/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index 7219b87e4667..f15674063760 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  greenlet = buildPythonPackage rec {
+  greenlet = buildPythonPackage (finalAttrs: {
     pname = "greenlet";
     version = "3.5.3";
     pyproject = true;
 
     src = fetchPypi {
-      inherit pname version;
+      inherit (finalAttrs) pname version;
       hash = "sha256-ph78AY/T6zF+7KMaupDunn8m8iiEp5tsbscVv3G7YvE=";
     };
 
@@ -45,7 +45,7 @@ let
       pushd ${placeholder "out"}/${python.sitePackages}
     '';
 
-    unittestFlagsArray = [ "greenlet.tests" ];
+    unittestFlags = [ "greenlet.tests" ];
 
     postCheck = ''
       popd
@@ -55,8 +55,10 @@ let
       doCheck = true;
     });
 
+    __structuredAttrs = true;
+
     meta = {
-      changelog = "https://github.com/python-greenlet/greenlet/blob/${version}/CHANGES.rst";
+      changelog = "https://github.com/python-greenlet/greenlet/blob/${finalAttrs.version}/CHANGES.rst";
       homepage = "https://github.com/python-greenlet/greenlet";
       description = "Module for lightweight in-process concurrent programming";
       license = with lib.licenses; [
@@ -64,6 +66,6 @@ let
         mit
       ];
     };
-  };
+  });
 in
 greenlet
