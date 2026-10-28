From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sigstore: 4.2.0 -> 4.5.1
Date: Wed, 28 Oct 2026 17:14:49 +0000
Message-ID: <580140.patch.018fddc9b217@nixpkgs.nixlore.dev>
In-Reply-To: <580140@nixpkgs.nixlore.dev>
References: <580140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580140/commits/018fddc9b21745800c836c14056af9d3d293065a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigstore/sigstore-python/compare/v4.2.0...v4.5.1

Changelog: https://github.com/sigstore/sigstore-python/blob/v4.5.1/CHANGELOG.md
---
 .../python-modules/sigstore/default.nix       | 31 +++----------------
 1 file changed, 4 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 33c970b98fc6..e0c0840e7396 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -4,25 +4,19 @@
   fetchFromGitHub,
 
   # build-system
-  flit-core,
+  uv-build,
 
   # dependencies
-  appdirs,
   cryptography,
   id,
-  importlib-resources,
   platformdirs,
-  pyasn1,
   pydantic,
   pyjwt,
-  pyopenssl,
   requests,
   rfc3161-client,
   rfc8785,
   rich,
-  securesystemslib,
   sigstore-models,
-  sigstore-protobuf-specs,
   sigstore-rekor-types,
   tuf,
 
@@ -37,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigstore";
-  version = "4.2.0";
+  version = "4.5.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,35 +39,27 @@ buildPythonPackage (finalAttrs: {
     owner = "sigstore";
     repo = "sigstore-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-33JjQdYH/FptFUo0CecWItm9qH1wGQPHdk/JSdX8QfQ=";
+    hash = "sha256-YpqkKyhgr8cZ3NxVGVmTkv1Wz+lqkBikHY4N2LVK/UI=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ uv-build ];
 
   pythonRelaxDeps = [
-    "cryptography"
     "rich"
-    "sigstore-models"
     "tuf"
   ];
 
   dependencies = [
-    appdirs
     cryptography
     id
-    importlib-resources
     platformdirs
-    pyasn1
     pydantic
     pyjwt
-    pyopenssl
     requests
     rfc3161-client
     rfc8785
     rich
-    securesystemslib
     sigstore-models
-    sigstore-protobuf-specs
     sigstore-rekor-types
     tuf
   ];
@@ -86,15 +72,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "sigstore" ];
 
-  disabledTestPaths = [
-    # AttributeError: module 'cryptography.hazmat.primitives.asymmetric.ec' has no attribute 'SECT163K1'
-    #
-    # Uses ec.SECT163K1 which cryptography 48 removed entirely.
-    # Upstream considers this over-testing (sigstore itself never uses this curve at runtime):
-    # https://github.com/sigstore/sigstore-python/issues/1603
-    "test/unit/internal/test_key_details.py"
-  ];
-
   disabledTests = [
     # Tests require network access
     "test_fail_init_url"
