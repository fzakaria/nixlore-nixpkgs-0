From: "Sped0n" <hi@sped0n.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diun: 4.33.1 -> 4.34.0
Date: Fri, 04 Dec 2026 06:39:06 +0000
Message-ID: <597364.patch.8fa9f15e70a0@nixpkgs.nixlore.dev>
In-Reply-To: <597364@nixpkgs.nixlore.dev>
References: <597364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597364/commits/8fa9f15e70a0698702cbf2c1e95b5718b6ef882e
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sped0n <hi@sped0n.com>
---
 pkgs/by-name/di/diun/package.nix | 29 ++++++++---------------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix
index 4bfc83147b16..45bdb2bd3230 100644
--- a/pkgs/by-name/di/diun/package.nix
+++ b/pkgs/by-name/di/diun/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
 }:
-# https://github.com/crazy-max/diun/blob/9ea9ffdfe144834c7ac88d9873cfcfc06970b0df/Dockerfile#L3
-buildGo126Module (finalAttrs: {
+# https://github.com/crazy-max/diun/blob/ea870be0b9838e6388e4662855dad6bf28ca07f1/Dockerfile#L3
+buildGo127Module (finalAttrs: {
   pname = "diun";
-  version = "4.33.1";
+  version = "4.34.0";
 
   src = fetchFromGitHub {
     owner = "crazy-max";
     repo = "diun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jEA5zPrnDwkY3QWt/0BTmMExFsACXgaRBiSjLyZBf9M=";
+    hash = "sha256-5mQ5yP3UihgswGaqvbuxmNYI76puIpMfnIB5VRby+4w=";
   };
   vendorHash = null;
 
@@ -31,22 +31,9 @@ buildGo126Module (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  checkFlags =
-    let
-      # these tests require a network connection
-      skippedTests = [
-        "TestTags"
-        "TestTagsWithDigest"
-        "TestCompareDigest"
-        "TestManifest"
-        "TestManifestMultiUpdatedPlatform"
-        "TestManifestMultiNotUpdatedPlatform"
-        "TestManifestVariant"
-        "TestManifestTaggedDigest"
-        "TestManifestTaggedDigestUnknownTag"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+  # these tests require the integration build tag and external services
+  excludedPackages = [ "test/integration" ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
