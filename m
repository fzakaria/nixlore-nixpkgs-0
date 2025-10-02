From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.sigstore: 3.6.4 -> 4.0.0
Date: Thu, 02 Oct 2025 07:34:49 +0000
Message-ID: <447934.patch.023a7dffb27a@nixpkgs.nixlore.dev>
In-Reply-To: <447934@nixpkgs.nixlore.dev>
References: <447934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447934/commits/023a7dffb27aca28af030260d4ac7954c65f03a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sigstore/sigstore-python/blob/4.0.0/CHANGELOG.md
---
 .../python-modules/sigstore/default.nix       | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 6c852835fac3..01681e3259c3 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -7,38 +7,36 @@
   flit-core,
   id,
   importlib-resources,
+  nix-update-script,
+  platformdirs,
   pretend,
+  pyasn1,
   pydantic,
   pyjwt,
   pyopenssl,
   pytestCheckHook,
-  pythonOlder,
   requests,
+  rfc3161-client,
+  rfc8785,
   rich,
-  nix-update-script,
   securesystemslib,
+  sigstore-models,
   sigstore-protobuf-specs,
   sigstore-rekor-types,
-  rfc3161-client,
   tuf,
-  rfc8785,
-  pyasn1,
-  platformdirs,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "sigstore-python";
-  version = "3.6.4";
+  version = "4.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = "sigstore-python";
     tag = "v${version}";
-    hash = "sha256-yxMNUKFwfNVE/vmkKUx4nhgwzp0cQk2o9IWI8U8to9g=";
+    hash = "sha256-KAHGg2o5t8qfbvLGTzaVoV7AcMkgi3rXxyOQgSASl7A=";
   };
 
   pythonRelaxDeps = [
@@ -64,6 +62,7 @@ buildPythonPackage rec {
     requests
     rich
     securesystemslib
+    sigstore-models
     sigstore-protobuf-specs
     sigstore-rekor-types
     tuf
