From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.social-auth-core: fix build
Date: Thu, 12 Nov 2026 10:59:06 +0000
Message-ID: <587127.patch.58ed7d29ad1e@nixpkgs.nixlore.dev>
In-Reply-To: <587127@nixpkgs.nixlore.dev>
References: <587127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587127/commits/58ed7d29ad1e4c57186078dbd005f30d0c2d4f65
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optional-dependencies didn't exist for this version

(cherry picked from commit 68eee034f80c63b260d1219c7364330ab9c9a5be)
---
 .../social-auth-core/default.nix              | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
index 8d13ebb26d86..1139ff0516bd 100644
--- a/pkgs/development/python-modules/social-auth-core/default.nix
+++ b/pkgs/development/python-modules/social-auth-core/default.nix
@@ -5,14 +5,13 @@
   defusedxml,
   fetchFromGitHub,
   httpretty,
-  lxml,
   oauthlib,
   pyjwt,
+  python3-openid,
   pytest-cov-stub,
   pytest-xdist,
   pytestCheckHook,
-  python-jose,
-  python3-openid,
+  google-auth,
   python3-saml,
   requests,
   requests-oauthlib,
@@ -43,15 +42,15 @@ buildPythonPackage rec {
     python3-openid
     requests
     requests-oauthlib
-  ];
+  ]
+  ++ pyjwt.optional-dependencies.crypto;
 
   optional-dependencies = {
-    openidconnect = [ python-jose ];
+    google-onetap = [ google-auth ];
     saml = [
-      lxml
       python3-saml
     ];
-    azuread = [ cryptography ];
+    # shopify = [ shopifyapi];
   };
 
   nativeCheckInputs = [
@@ -64,20 +63,16 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  disabledTests = [
+    # network access
+    "test_invalid_signature"
+  ];
   disabledTestPaths = [
-    # missing google-auth-stubs
-    "social_core/tests/backends/test_google.py"
-
     # network access
     "social_core/tests/backends/test_steam.py::SteamOpenIdMissingSteamIdTest::test_login"
     "social_core/tests/backends/test_steam.py::SteamOpenIdMissingSteamIdTest::test_partial_pipeline"
   ];
 
-  # FIXME: the whole package needs more attention here in nixpkgs 26.05
-  disabledTests = [
-    "test_invalid_signature"
-  ];
-
   pythonImportsCheck = [ "social_core" ];
 
   meta = {
