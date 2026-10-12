From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.oauthenticator: 17.3.0 -> 17.4.0
Date: Mon, 12 Oct 2026 20:38:21 +0000
Message-ID: <573357.patch.82358ef00bcb@nixpkgs.nixlore.dev>
In-Reply-To: <573357@nixpkgs.nixlore.dev>
References: <573357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573357/commits/82358ef00bcb52fb03c84a1292f35495f4be266b
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
Assisted-By: Claude Sonnet 5.5
---
 .../python-modules/oauthenticator/default.nix | 58 ++++++++++---------
 1 file changed, 31 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/oauthenticator/default.nix b/pkgs/development/python-modules/oauthenticator/default.nix
index aa9789ea836c..2034ec35d8d7 100644
--- a/pkgs/development/python-modules/oauthenticator/default.nix
+++ b/pkgs/development/python-modules/oauthenticator/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  fetchpatch,
   google-api-python-client,
   google-auth-oauthlib,
   jsonschema,
@@ -14,22 +15,41 @@
   requests,
   requests-mock,
   ruamel-yaml,
-  setuptools,
+  hatchling,
+  hatch-requirements-txt,
   tornado,
   traitlets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oauthenticator";
-  version = "17.3.0";
+  version = "17.4.0";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5dkMskEf/z3G/MFjNGgjPA4OAjlCLAh8dzTRaFBVuPM=";
+  src = fetchFromGitHub {
+    owner = "jupyterhub";
+    repo = "oauthenticator";
+    tag = finalAttrs.version;
+    hash = "sha256-s5YRAVr0s1mYZU5lzxYsebOZBayF4FX99gkmbuII014=";
   };
 
-  build-system = [ setuptools ];
+  patches = [
+    # Tests assert on the exact set of keys of the auth model, which fails
+    # since JupyterHub 6 adds new user fields.
+    # https://github.com/jupyterhub/oauthenticator/pull/841
+    (fetchpatch {
+      name = "dont-fail-tests-when-jupyterhub-adds-new-user-fields.patch";
+      url = "https://github.com/jupyterhub/oauthenticator/commit/7c9ee3d9b4ab1a767aedef171efe02a084ca54db.patch";
+      excludes = [ "oauthenticator/tests/test_oidc.py" ];
+      hash = "sha256-iBUbXUXTXfMI+nSnp772/coSii8J81JTDKolE2ONicI=";
+    })
+  ];
+
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+  ];
 
   dependencies = [
     jsonschema
@@ -55,32 +75,16 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-mock
   ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  disabledTests = [
-    # Tests are outdated, https://github.com/jupyterhub/oauthenticator/issues/432
-    "test_azuread"
-    "test_mediawiki"
-    # Tests require network access
-    "test_allowed"
-    "test_auth0"
-    "test_bitbucket"
-    "test_cilogon"
-    "test_github"
-    "test_gitlab"
-    "test_globus"
-    "test_google"
-    "test_openshift"
-  ];
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "oauthenticator" ];
 
   meta = {
     description = "Authenticate JupyterHub users with common OAuth providers";
     homepage = "https://github.com/jupyterhub/oauthenticator";
-    changelog = "https://github.com/jupyterhub/oauthenticator/blob/${version}/docs/source/reference/changelog.md";
+    changelog = "https://github.com/jupyterhub/oauthenticator/blob/${finalAttrs.src.rev}/docs/source/reference/changelog.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     teams = with lib.teams; [ jupyter ];
   };
-}
+})
