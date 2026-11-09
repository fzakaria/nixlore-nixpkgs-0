From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.swh-auth: 0.10.2 -> 0.11.0
Date: Mon, 09 Nov 2026 21:27:14 +0000
Message-ID: <585705.patch.c0ba6cd916d1@nixpkgs.nixlore.dev>
In-Reply-To: <585705@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705/commits/c0ba6cd916d1d3a3732b9d8022d8b5921dadef1e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-auth/default.nix       | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/swh-auth/default.nix b/pkgs/development/python-modules/swh-auth/default.nix
index d1a6ca3d299e..619cb08fa69b 100644
--- a/pkgs/development/python-modules/swh-auth/default.nix
+++ b/pkgs/development/python-modules/swh-auth/default.nix
@@ -3,25 +3,32 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitLab,
-  setuptools,
-  setuptools-scm,
+
+  # Build system
+  hatchling,
+  hatch-requirements-txt,
+  hatch-vcs,
+
+  # Dependencies
   click,
   python-keycloak,
-  python-jose,
   pyyaml,
   swh-core,
+
+  # Tests
   aiocache,
   httpx,
   pytestCheckHook,
   pytest-django,
   pytest-mock,
+  requests-mock,
   djangorestframework,
   starlette,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-auth";
-  version = "0.10.2";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -30,18 +37,18 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fRkhSpgguBff+vIOploi8i2qzd9qmsswiC62rIcY5bE=";
+    hash = "sha256-A+Vs+i6rGxrDh1AhqYy6d9N/J+DDnKz17ciGKjOU2m8=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatchling
+    hatch-requirements-txt
+    hatch-vcs
   ];
 
   dependencies = [
     click
     python-keycloak
-    python-jose
     pyyaml
     swh-core
   ];
@@ -58,6 +65,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     pytest-django
     pytest-mock
+    requests-mock
     starlette
   ];
 
