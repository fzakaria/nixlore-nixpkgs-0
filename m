From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.chirpstack-api: generate protobuf modules
Date: Tue, 17 Nov 2026 03:29:16 +0000
Message-ID: <589296.patch.533e6c6b9e4d@nixpkgs.nixlore.dev>
In-Reply-To: <589296@nixpkgs.nixlore.dev>
References: <589296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589296/commits/533e6c6b9e4d62a030c9ca600a65100e19c77f75
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chirpstack-api/default.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/chirpstack-api/default.nix b/pkgs/development/python-modules/chirpstack-api/default.nix
index 9993e5e77f65..3f7f17fccfc3 100644
--- a/pkgs/development/python-modules/chirpstack-api/default.nix
+++ b/pkgs/development/python-modules/chirpstack-api/default.nix
@@ -5,6 +5,8 @@
   setuptools,
   google-api-core,
   grpcio,
+  grpcio-tools,
+  protobuf,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -19,19 +21,32 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-be2RT+lQvZc0+GbihpLwPgMXb4qOF+xWQ45tuvul0Rg=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/api/python/src";
-
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ grpcio-tools ];
+
+  preBuild = ''
+    make -C api/python pre-build common gw api integration stream
+    cd api/python/src
+  '';
+
   dependencies = [
     google-api-core
     grpcio
+    protobuf
   ];
 
   # Module has no tests
   doCheck = false;
 
-  pythonImportsCheck = [ "chirpstack_api" ];
+  pythonImportsCheck = [
+    "chirpstack_api"
+    "chirpstack_api.api"
+    "chirpstack_api.common"
+    "chirpstack_api.gw"
+    "chirpstack_api.integration"
+    "chirpstack_api.stream"
+  ];
 
   meta = {
     description = "ChirpStack gRPC API message and service wrappers for Python";
