From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3Packages.social-auth-core: 4.9.1 -> 5.1.0
Date: Fri, 10 Jul 2026 13:54:38 +0000
Message-ID: <540351.patch.52ee227ac711@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/52ee227ac711198668935866230cb24b035958be
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-social-auth/social-core/compare/4.9.1...5.1.0

Changelog: https://github.com/python-social-auth/social-core/blob/5.1.0/CHANGELOG.md
---
 .../social-auth-core/default.nix              | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
index a4b893b5e62c..b63471608479 100644
--- a/pkgs/development/python-modules/social-auth-core/default.nix
+++ b/pkgs/development/python-modules/social-auth-core/default.nix
@@ -21,21 +21,22 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "social-auth-core";
-  version = "4.9.1";
+  version = "5.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "python-social-auth";
     repo = "social-core";
-    tag = version;
-    hash = "sha256-HIRqueDoT5MiK5wYto1/MhZOJVBGUdsHma/klOyVHtM=";
+    tag = finalAttrs.version;
+    hash = "sha256-1cpVyKi/MLaABzWZiCW5yNEq49Md0NCZ+0zWUvbjlss=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     defusedxml
     oauthlib
@@ -62,7 +63,7 @@ buildPythonPackage rec {
     responses
     typing-extensions
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
     # missing google-auth-stubs
@@ -71,6 +72,9 @@ buildPythonPackage rec {
     # network access
     "social_core/tests/backends/test_steam.py::SteamOpenIdMissingSteamIdTest::test_login"
     "social_core/tests/backends/test_steam.py::SteamOpenIdMissingSteamIdTest::test_partial_pipeline"
+
+    # shopify is not packaged
+    "social_core/tests/backends/test_shopify.py"
   ];
 
   pythonImportsCheck = [ "social_core" ];
@@ -78,8 +82,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for social authentication/registration mechanisms";
     homepage = "https://github.com/python-social-auth/social-core";
-    changelog = "https://github.com/python-social-auth/social-core/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/python-social-auth/social-core/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
