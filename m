From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/57] python3Packages.pysilero-vad: 2.1.1 -> 3.0.1
Date: Wed, 07 Jan 2026 18:10:18 +0000
Message-ID: <477824.patch.816647ef4e76@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/816647ef4e7666423c40f8a34b4dc2e69b571a36
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/pysilero-vad/blob/v3.0.1/CHANGELOG.md
---
 .../python-modules/pysilero-vad/default.nix   | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pysilero-vad/default.nix b/pkgs/development/python-modules/pysilero-vad/default.nix
index 8030df431d92..c7f2296bf646 100644
--- a/pkgs/development/python-modules/pysilero-vad/default.nix
+++ b/pkgs/development/python-modules/pysilero-vad/default.nix
@@ -7,42 +7,38 @@
   # build-system
   setuptools,
 
-  # dependencies
-  numpy,
-  onnxruntime,
-
   # tests
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pysilero-vad";
-  version = "2.1.1";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pysilero-vad";
     tag = "v${version}";
-    hash = "sha256-zxvYvPnL99yIVHrzbRbKmTazzlefOS+s2TAWLweRSYE=";
+    hash = "sha256-DZjinW4jXsygJSUq3iNt82mbnVj7DN8hUxUDe1NkpHM=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    numpy
-    onnxruntime
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pysilero_vad" ];
 
   # aarch64-linux onnxruntime tries to get cpu information from /sys, which isn't available
   # inside the nix build sandbox.
-  doCheck = stdenv.buildPlatform.system != "aarch64-linux";
+  #doCheck = stdenv.buildPlatform.system != "aarch64-linux";
   dontUsePythonImportsCheck = stdenv.buildPlatform.system == "aarch64-linux";
 
+  preCheck = ''
+    # don't shadow the build result during tests
+    rm -rf pysilero_vad
+  '';
+
   meta = {
     description = "Pre-packaged voice activity detector using silero-vad";
     homepage = "https://github.com/rhasspy/pysilero-vad";
