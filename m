From: "lemonsterfy" <lemonsterfy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebtransport: 0.16.1 -> 0.20.1
Date: Sat, 01 Aug 2026 19:24:41 +0000
Message-ID: <548175.patch.1bf6670102b2@nixpkgs.nixlore.dev>
In-Reply-To: <548175@nixpkgs.nixlore.dev>
References: <548175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548175/commits/1bf6670102b23434e5982dbaedee934fcec11806
X-GitHub-Login: lemonsterfy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywebtransport/default.nix | 29 ++++---------------
 1 file changed, 5 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pywebtransport/default.nix b/pkgs/development/python-modules/pywebtransport/default.nix
index d1e93433fe5e..a2368efcb86b 100644
--- a/pkgs/development/python-modules/pywebtransport/default.nix
+++ b/pkgs/development/python-modules/pywebtransport/default.nix
@@ -4,35 +4,30 @@
   clang,
   fetchFromGitHub,
   llvmPackages,
-  msgpack,
   pkg-config,
-  protobuf,
-  psutil,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   rustPlatform,
-  types-psutil,
-  uvloop,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pywebtransport";
-  version = "0.16.1";
+  version = "0.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtransport";
     repo = "pywebtransport";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DKvWSu2ufoIsBODNfFbM9JUtY81mmUISmD+qMQ6UVDI=";
+    hash = "sha256-sgD5+yk6QpNVBXGfELavYNl9E0rBuk6TTH8BDwKzEng=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     cargoRoot = "crates";
-    hash = "sha256-gplelmBqntws+64DmjOZ5xbo3L/f+3+oasi5qLXT1pg=";
+    hash = "sha256-JgnXV1hRDvXJdIWYxFACsL4dNpyAnperTJZOQS2UT5A=";
   };
 
   build-system = with rustPlatform; [
@@ -54,35 +49,21 @@ buildPythonPackage (finalAttrs: {
     ln -s crates/Cargo.lock Cargo.lock || true
   '';
 
-  optional-dependencies = {
-    msgpack = [ msgpack ];
-    protobuf = [ protobuf ];
-  };
-
   nativeCheckInputs = [
-    psutil
     pytest-asyncio
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
-    types-psutil
-    uvloop
-  ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
-
-  disabledTestPaths = [
-    # Tests require network access
-    "tests/e2e"
   ];
 
   preCheck = ''
-    cp -v $out/lib/python*/site-packages/pywebtransport/_wtransport*.so src/pywebtransport/
+    cp -v $out/lib/python*/site-packages/pywebtransport/_pywebtransport*.so src/pywebtransport/
   '';
 
   pythonImportsCheck = [ "pywebtransport" ];
 
   meta = {
-    description = "WebTransport stack for Python";
+    description = "Async-native WebTransport stack";
     homepage = "https://github.com/wtransport/pywebtransport";
     changelog = "https://github.com/wtransport/pywebtransport/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
