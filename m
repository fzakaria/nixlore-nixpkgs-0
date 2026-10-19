From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerlab: 0.78.2 -> 0.81.1
Date: Mon, 19 Oct 2026 20:46:01 +0000
Message-ID: <576116.patch.98a46f4b8900@nixpkgs.nixlore.dev>
In-Reply-To: <576116@nixpkgs.nixlore.dev>
References: <576116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576116/commits/98a46f4b890061f1cf2b05e34827a5e020d1e711
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/srl-labs/containerlab/releases/tag/v0.81.1

Skip TestResolveNetemNodeFromTopology, added in 0.79, which needs the
Docker socket and so cannot run in the build sandbox.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/co/containerlab/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
index 8a7d6f33b601..38efbc7624e0 100644
--- a/pkgs/by-name/co/containerlab/package.nix
+++ b/pkgs/by-name/co/containerlab/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "containerlab";
-  version = "0.78.2";
+  version = "0.81.1";
 
   src = fetchFromGitHub {
     owner = "srl-labs";
     repo = "containerlab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dDIG3Hfx24H9AkzSFgwzPeNeoX89kO2RzW8iNyKyrC0=";
+    hash = "sha256-rIOSfaQA3+whl4gL+ARCRxXjzpVdl9TdgJKBNz6BPVk=";
   };
 
-  vendorHash = "sha256-kRBYjxirApj91hNBz3a+NyRm8SqRTVeQQCz+JFsKY0U=";
+  vendorHash = "sha256-LtLRsSgYnKqJECJkY8PJsO/AxPWzvLjXaW1x9QsjFmE=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,9 +39,9 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [
     # Not available in sandbox:
-    # - docker.sock needed for TestVerifyLinks
+    # - docker.sock needed for TestVerifyLinks and TestResolveNetemNodeFromTopology
     # - /proc/modules needed for KernelModulesLoaded
-    "-skip=^TestVerifyLinks$|^TestIsKernelModuleLoaded$"
+    "-skip=^TestVerifyLinks$|^TestIsKernelModuleLoaded$|^TestResolveNetemNodeFromTopology$"
   ];
 
   postInstall = ''
