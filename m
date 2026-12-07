From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vitess: 24.0.3 -> 24.0.6
Date: Mon, 07 Dec 2026 21:51:11 +0000
Message-ID: <598963.patch.b715ebdd055b@nixpkgs.nixlore.dev>
In-Reply-To: <598963@nixpkgs.nixlore.dev>
References: <598963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598963/commits/b715ebdd055be187ebc0c70a5bd3495c263554d7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nix-update-script, versionCheckHook and mainProgram.

Assisted-by: Claude Code
---
 pkgs/by-name/vi/vitess/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vitess/package.nix b/pkgs/by-name/vi/vitess/package.nix
index 4645aa5cc1c8..2094efe46285 100644
--- a/pkgs/by-name/vi/vitess/package.nix
+++ b/pkgs/by-name/vi/vitess/package.nix
@@ -2,21 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   sqlite,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "vitess";
-  version = "24.0.3";
+  version = "24.0.6";
 
   src = fetchFromGitHub {
     owner = "vitessio";
     repo = "vitess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uORRLos9ybCYmqdR0XM4TwtLr1pmVnbDLCvHkjtl4rE=";
+    hash = "sha256-K9+XFbV40nOhk/7c43rodgU0eSOA++ueel2nEk7lA48=";
   };
 
-  vendorHash = "sha256-S6hzgSIYJdTKFMFpNqYyWzcMGT4aSaWE6SfmOWB7NOM=";
+  vendorHash = "sha256-lpQgC2RHkmgGD5XDrSIG8iYstmfJ0s8u7Deb8zsSqj8=";
 
   buildInputs = [ sqlite ];
 
@@ -25,11 +27,17 @@ buildGoModule (finalAttrs: {
   # integration tests require access to syslog and root
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://vitess.io/";
     changelog = "https://github.com/vitessio/vitess/releases/tag/v${finalAttrs.version}";
     description = "Database clustering system for horizontal scaling of MySQL";
     license = lib.licenses.asl20;
+    mainProgram = "vtctldclient";
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
