From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit-cli: modernize
Date: Thu, 20 Aug 2026 03:42:41 +0000
Message-ID: <554574.patch.c7bebb5ad92b@nixpkgs.nixlore.dev>
In-Reply-To: <554574@nixpkgs.nixlore.dev>
References: <554574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554574/commits/c7bebb5ad92becb2de4ea1a92013b83d9deca042
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/livekit-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index 56be7dccc043..3056bfab5c91 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -3,15 +3,18 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  testers,
   pkg-config,
   portaudio,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "livekit-cli";
   version = "2.18.2";
 
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit-cli";
@@ -29,8 +32,10 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/lk" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = {
     description = "Command line interface to LiveKit";
