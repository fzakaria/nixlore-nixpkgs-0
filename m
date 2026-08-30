From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python3Packages.sphinxcontrib-openapi: migrate to pyproject
Date: Sun, 30 Aug 2026 12:07:58 +0000
Message-ID: <557994.patch.6f6d02b72e89@nixpkgs.nixlore.dev>
In-Reply-To: <557994@nixpkgs.nixlore.dev>
References: <557994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557994/commits/6f6d02b72e892137bff3ecfae139449a2ffd7914
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/sphinxcontrib-openapi/default.nix  | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index 8a5a6b9fdbc9..9f3d869b3c11 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   deepmerge,
   fetchPypi,
+  setuptools,
   setuptools-scm,
   jsonschema,
   picobox,
@@ -14,15 +15,19 @@
 buildPythonPackage rec {
   pname = "sphinxcontrib-openapi";
   version = "0.8.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-34g4CKW15LQROtaXGFxDo/Qt89znBFOveLpwdpB+miA=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
     deepmerge
     jsonschema
     picobox
