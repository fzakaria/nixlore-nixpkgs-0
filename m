From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.protobuf-py: add changelog to meta
Date: Sat, 24 Oct 2026 12:49:38 +0000
Message-ID: <578312.patch.9b8e169bea2a@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/9b8e169bea2a3e81d6a4b103f0b1a4a58f17b1eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/protobuf-py/default.nix          | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
index 31d50b718d7d..bd3fa273b637 100644
--- a/pkgs/development/python-modules/protobuf-py/default.nix
+++ b/pkgs/development/python-modules/protobuf-py/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pname = "protobuf-py";
   # connectrpc requires this exact version and e2b requires <0.2; bump all three
   # together.
-  version = "0.3.0";
+  version = "0.2.0";
   pyproject = true;
 
   # No tag on GitHub for this release: bufbuild/protobuf-py's only tag is v0.2.0,
@@ -22,16 +22,12 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "protobuf_py";
     inherit (finalAttrs) version;
-    hash = "sha256-P9GHOAqFuYUOxUizJOsab146cNYtSD73PE7WLgeRwmw=";
+    hash = "sha256-LOxHwEYvjQv8Ghy76c92bsZcqVEwcA8K/rli6dfTRU8=";
   };
 
-  build-system = [
-    uv-build
-  ];
+  build-system = [ uv-build ];
 
-  dependencies = [
-    protobuf-py-ext
-  ];
+  dependencies = [ protobuf-py-ext ];
 
   pythonImportsCheck = [ "protobuf" ];
 
@@ -44,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Idiomatic Protocol Buffers for Python";
     homepage = "https://github.com/bufbuild/protobuf-py";
+    changelog = "https://github.com/bufbuild/protobuf-py/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mishushakov ];
   };
