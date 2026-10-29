From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ovhcloud-cli: 0.15.0 -> 0.16.0
Date: Thu, 29 Oct 2026 01:49:54 +0000
Message-ID: <580344.patch.5952e16b2ad8@nixpkgs.nixlore.dev>
In-Reply-To: <580344@nixpkgs.nixlore.dev>
References: <580344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580344/commits/5952e16b2ad8295bcfcf549a9e10e9f5551f2429
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ovh/ovhcloud-cli/compare/v0.15.0...v0.16.0

Changelog: https://github.com/ovh/ovhcloud-cli/releases/tag/v0.16.0
---
 pkgs/by-name/ov/ovhcloud-cli/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ov/ovhcloud-cli/package.nix b/pkgs/by-name/ov/ovhcloud-cli/package.nix
index a9d5964c09a6..223f75c59bf9 100644
--- a/pkgs/by-name/ov/ovhcloud-cli/package.nix
+++ b/pkgs/by-name/ov/ovhcloud-cli/package.nix
@@ -1,23 +1,24 @@
 {
   lib,
-  buildGo126Module,
+  stdenv,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   testers,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "ovhcloud-cli";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "ovh";
     repo = "ovhcloud-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XP2wvmPj5LzyMSofC8Wz3Q7pXXXz3U+7/1m+39nQHjI=";
+    hash = "sha256-oo2/OUysEMptnrgqkciKbN/eYbZCf8DU7R+TSsD/m7g=";
   };
 
-  vendorHash = "sha256-x5tYdKFBznd1jnFgHlDojD8aSuWWCi0CY4YoOpwvNz4=";
+  vendorHash = "sha256-DdoWi2Ica8LvHHDLkjJNo+3yeLIYwtvX//YQZpfoVa0=";
 
   env.CGO_ENABLED = 0;
 
@@ -31,6 +32,13 @@ buildGo126Module (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ovhcloud \
+      --bash <($out/bin/ovhcloud completion bash) \
+      --fish <($out/bin/ovhcloud completion fish) \
+      --zsh <($out/bin/ovhcloud completion zsh)
+  '';
+
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = "ovhcloud version";
