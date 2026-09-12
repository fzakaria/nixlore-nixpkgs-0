From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: modernize
Date: Sat, 12 Sep 2026 03:58:59 +0000
Message-ID: <562463.patch.a49263e7f9fb@nixpkgs.nixlore.dev>
In-Reply-To: <562463@nixpkgs.nixlore.dev>
References: <562463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562463/commits/a49263e7f9fbb5f8ae9319ae86d83549613be30d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ll/llmfit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 1e175faeac19..cab25a1e7b89 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -9,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
   version = "1.1.10";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "AlexsJones";
     repo = "llmfit";
@@ -18,6 +21,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1lK/zNcSei/DRInfl2I3EanmuXk0LqRVyFF7G3bJPXU=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
