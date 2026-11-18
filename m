From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysail: fix build with system libraries
Date: Wed, 18 Nov 2026 11:33:01 +0000
Message-ID: <589892.patch.19a710392585@nixpkgs.nixlore.dev>
In-Reply-To: <589892@nixpkgs.nixlore.dev>
References: <589892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589892/commits/19a710392585c7822b0f639a99b06619f185b4ef
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/pysail/default.nix | 6 ++++++
 pkgs/top-level/python-packages.nix                 | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pysail/default.nix b/pkgs/development/python-modules/pysail/default.nix
index 8081bf3097be..0edb4b415031 100644
--- a/pkgs/development/python-modules/pysail/default.nix
+++ b/pkgs/development/python-modules/pysail/default.nix
@@ -6,8 +6,11 @@
   pysail,
   sail,
 
+  aws-lc,
+  pkg-config,
   protoc,
   protobuf,
+  zstd,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -26,11 +29,14 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
+    pkg-config
     protoc
   ];
 
   buildInputs = [
+    aws-lc
     protobuf
+    zstd
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b88512b2edf..5397bad75eec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16373,6 +16373,7 @@ self: super: with self; {
 
   pysail = callPackage ../development/python-modules/pysail {
     protoc = pkgs.protobuf;
+    inherit (pkgs) zstd;
   };
 
   pysam = callPackage ../development/python-modules/pysam { };
