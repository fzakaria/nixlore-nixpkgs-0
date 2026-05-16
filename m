From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nominal-api-protos: fix runtime dependencies
Date: Sat, 16 May 2026 19:20:51 +0000
Message-ID: <521063.patch.8f4c687aa427@nixpkgs.nixlore.dev>
In-Reply-To: <521063@nixpkgs.nixlore.dev>
References: <521063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521063/commits/8f4c687aa4276ced210ac2dfb6af0876f20dfb97
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nominal-api-protos/default.nix         | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
index c3b5b6eb5a2e..7406d631b943 100644
--- a/pkgs/development/python-modules/nominal-api-protos/default.nix
+++ b/pkgs/development/python-modules/nominal-api-protos/default.nix
@@ -4,6 +4,8 @@
   fetchPypi,
   setuptools,
   protobuf,
+  grpcio,
+  grpcio-tools,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +22,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ protobuf ];
+  dependencies = [
+    protobuf
+    grpcio
+    grpcio-tools
+  ];
 
   pythonImportsCheck = [ "nominal_api_protos" ];
 
