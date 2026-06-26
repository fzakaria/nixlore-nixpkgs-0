From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] seaweedfs: 4.19 -> 4.24
Date: Fri, 26 Jun 2026 12:32:33 +0000
Message-ID: <535625.patch.22737c1f79d1@nixpkgs.nixlore.dev>
In-Reply-To: <535625@nixpkgs.nixlore.dev>
References: <535625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535625/commits/22737c1f79d1840cf1c8da3d02fe922b1ca607a6
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 484dbb043aae00b076f1ce45c756ad4b8d9d9507)
---
 pkgs/by-name/se/seaweedfs/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index dd015233d990..df8ae59e1a78 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -5,13 +5,14 @@
   installShellFiles,
   lib,
   libredirect,
+  glibc,
   nix-update-script,
   stdenv,
   versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "4.19";
+  version = "4.24";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
@@ -24,7 +25,7 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
       popd
     '';
-    hash = "sha256-xMfV3WE10iP8MqxYd5w8JRUL5O7vO6ATN1ZEHB8MRxg=";
+    hash = "sha256-PYVCoeO+EYZ87gNwd9r+wgkpoeLhKKmV8fOimKkqR6w";
   };
 
   postPatch = ''
@@ -32,7 +33,11 @@ buildGoModule (finalAttrs: {
     rm -rf unmaintained
   '';
 
-  vendorHash = "sha256-mGiA91y6ebbbdAu0+ZDylUDuZb8vcNaqeGv70/IFx9k=";
+  vendorHash = "sha256-lTCfs/4FrICgb+uESM3XZBdinQw9Z0GrHkCIwmKSRh8";
+
+  buildInputs = [
+    glibc.static
+  ];
 
   nativeBuildInputs = [
     installShellFiles
@@ -64,6 +69,7 @@ buildGoModule (finalAttrs: {
   };
 
   preBuild = ''
+    export NIX_CFLAGS_LINK="-L${glibc.static}/lib"
     ldflags+=" -X \"github.com/seaweedfs/seaweedfs/weed/util/version.COMMIT=$(<COMMIT)\""
   '';
 
@@ -71,9 +77,10 @@ buildGoModule (finalAttrs: {
     # Test all targets.
     unset subPackages
 
+    export NIX_CFLAGS_LINK="-L${glibc.static}/lib"
     # Remove tests that require specialized environment or additional setup
     # that's not possible to achieve inside a sandbox.
-    for i in test/{fuse_integration,kafka,s3,sftp,volume_server}; do
+    for i in test/{fuse_dlm,fuse_integration,fuse_p2p,kafka,nfs,s3,sftp,volume_server}; do
       find "$i" -name '*_test.go' -delete
     done
 
