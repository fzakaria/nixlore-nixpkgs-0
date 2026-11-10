From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.social-auth-core: fix build
Date: Tue, 10 Nov 2026 18:26:36 +0000
Message-ID: <586316.patch.68eee034f80c@nixpkgs.nixlore.dev>
In-Reply-To: <586316@nixpkgs.nixlore.dev>
References: <586316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586316/commits/68eee034f80c63b260d1219c7364330ab9c9a5be
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optional-dependencies didn't exist for this version
---
 .../social-auth-core/default.nix              | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
index cc70d09782ad..7b3f33e19de6 100644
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
@@ -43,15 +42,15 @@ buildPythonPackage (finalAttrs: {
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
@@ -65,13 +64,6 @@ buildPythonPackage (finalAttrs: {
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
-    # missing google-auth-stubs
-    "social_core/tests/backends/test_google.py"
-
-    # network access
-    "social_core/tests/backends/test_steam.py::SteamOpenIdMissingSteamIdTest::test_login"
-    "social_core/tests/backends/test_steam.py::SteamOpenIdMissingSteamIdTest::test_partial_pipeline"
-
     # shopify is not packaged
     "social_core/tests/backends/test_shopify.py"
   ];
