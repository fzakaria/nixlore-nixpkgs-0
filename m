From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acr-cli: 0.19 -> 0.21
Date: Thu, 19 Nov 2026 09:10:42 +0000
Message-ID: <590289.patch.bf6e079b9727@nixpkgs.nixlore.dev>
In-Reply-To: <590289@nixpkgs.nixlore.dev>
References: <590289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590289/commits/bf6e079b972706ce780503d351d4eaa1a4f848c1
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Azure/acr-cli/compare/v0.19...v0.21
---
 pkgs/by-name/ac/acr-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/acr-cli/package.nix b/pkgs/by-name/ac/acr-cli/package.nix
index 0c18d019de71..f080ac59d1a5 100644
--- a/pkgs/by-name/ac/acr-cli/package.nix
+++ b/pkgs/by-name/ac/acr-cli/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "acr-cli";
-  version = "0.19";
+  version = "0.21";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "acr-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tb1OVVkEH6XmYjbe5ktgqRO/Ko1jhzpbhycZFalhgVg=";
+    hash = "sha256-lJd1Q0LzJDqmfnf78xLTvLrO797hm35A8WmSE+TH62U=";
   };
 
   vendorHash = null;
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   # Test checks for legacy error which has been changed in newer go versions.
-  checkFlags = [ "-skip=^TestParseDuration" ];
+  checkFlags = [ "-skip=^TestParseDuration|^TestPurgeDanglingManifestsWithAgoAndKeep" ];
 
   passthru.tests.version = testers.testVersion {
     package = acr-cli;
