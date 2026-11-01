From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.pyqwest: use system aws-lc and zstd
Date: Sun, 01 Nov 2026 15:25:17 +0000
Message-ID: <581804.patch.419f6dfc5671@nixpkgs.nixlore.dev>
In-Reply-To: <581804@nixpkgs.nixlore.dev>
References: <581804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581804/commits/419f6dfc5671fe994c9039f7ceaa7e861ae8a18f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqwest/default.nix            | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwest/default.nix b/pkgs/development/python-modules/pyqwest/default.nix
index 4a31f3f74d89..88e637418a62 100644
--- a/pkgs/development/python-modules/pyqwest/default.nix
+++ b/pkgs/development/python-modules/pyqwest/default.nix
@@ -3,12 +3,12 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # build-system
-  cmake,
   rustPlatform,
+  pkg-config,
 
   # dependencies
   opentelemetry-api,
+  pkgsHostTarget,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -39,20 +39,21 @@ buildPythonPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    # Only invoked by aws-lc-sys' build script; there is no top-level
-    # CMakeLists.txt to configure.
-    cmake
+    pkg-config
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
-  dontUseCmakeConfigure = true;
-
   dependencies = [
     opentelemetry-api
   ];
 
+  buildInputs = [
+    pkgsHostTarget.aws-lc
+    pkgsHostTarget.zstd
+  ];
+
   pythonImportsCheck = [ "pyqwest" ];
 
   # The test suite spins up local HTTP/1, HTTP/2 and HTTP/3 servers through
