From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tmodbus: 0.4.1 -> 0.5.0
Date: Mon, 27 Jul 2026 19:45:55 +0000
Message-ID: <546406.patch.2dd36e88dea0@nixpkgs.nixlore.dev>
In-Reply-To: <546406@nixpkgs.nixlore.dev>
References: <546406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546406/commits/2dd36e88dea0c270266002ecfe4f6223e5f33a47
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wlcrs/tmodbus/releases/tag/v0.5.0
---
 .../python-modules/tmodbus/default.nix        | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tmodbus/default.nix b/pkgs/development/python-modules/tmodbus/default.nix
index c2add12f2075..76eca42fe43b 100644
--- a/pkgs/development/python-modules/tmodbus/default.nix
+++ b/pkgs/development/python-modules/tmodbus/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
   hatchling,
   hatch-vcs,
@@ -9,17 +10,18 @@
   rustPlatform,
   serialx,
   socat,
+  sybil,
   tenacity,
 }:
 
 let
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "wlcrs";
     repo = "tmodbus";
     tag = "v${version}";
-    hash = "sha256-pVP2QaCYkeeKhlEha7qIyNhbN1DfVyRxTSZBloEMXxc=";
+    hash = "sha256-NbDa6AEhk28qGg2URqdfySXN6JIu/CMEQt8raNWv+A4=";
   };
 
   rmodbus-server = rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,7 +32,7 @@ let
 
     sourceRoot = "${src.name}/integration_tests/rmodbus";
 
-    cargoHash = "sha256-t7lJ7zC5+z1E/EDWTPR6cbGhcy/RmtXQXon+FiXRZlI=";
+    cargoHash = "sha256-wJ6HVtl7X+1M3By06q02K2naBFEvZNWh42StOhJbYt0=";
 
     meta = {
       description = "Rust Modbus server";
@@ -47,7 +49,7 @@ let
 
     sourceRoot = "${src.name}/integration_tests/tokio";
 
-    cargoHash = "sha256-grYnQxf0CH7hkFq1zTMxw6brtHfCheh/O2EtPPPpVqA=";
+    cargoHash = "sha256-/V10uVQPgiqp05557OvhVgo/jDyWopRUUAkf4Ibfh/E=";
 
     meta = {
       description = "Rust Tokio Modbus server";
@@ -65,9 +67,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   postPatch = ''
-    substituteInPlace \
-      integration_tests/tokio/test_tokio_client.py \
-      integration_tests/rmodbus/test_rmodbus_client.py \
+    substituteInPlace integration_tests/helpers.py \
       --replace-fail "/usr/bin/socat" "${lib.getExe socat}"
 
     mkdir -p integration_tests/{rmodbus,tokio}/target/release
@@ -81,18 +81,21 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  dependencies = [ tenacity ];
+
   optional-dependencies = {
     async-serial = [
       serialx
     ];
-    smart = [
-      tenacity
+    security = [
+      cryptography
     ];
   };
 
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    sybil
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
