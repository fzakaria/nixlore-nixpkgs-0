From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype-cli: modernize
Date: Wed, 23 Sep 2026 14:09:18 +0000
Message-ID: <566213.patch.eef4c36fb770@nixpkgs.nixlore.dev>
In-Reply-To: <566213@nixpkgs.nixlore.dev>
References: <566213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566213/commits/eef4c36fb77007175ec1cb40b4b05ed06076f786
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anytype-cli/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
index 27a6bb52a1bb..54e5d155d9b7 100644
--- a/pkgs/by-name/an/anytype-cli/package.nix
+++ b/pkgs/by-name/an/anytype-cli/package.nix
@@ -2,8 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   tantivy-go,
+  versionCheckHook,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   __structuredAttrs = true;
@@ -26,10 +27,12 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/anyproto/anytype-cli/core.Version=v${finalAttrs.version}"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
