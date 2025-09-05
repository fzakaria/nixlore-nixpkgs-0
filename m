From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] amazon-ssm-agent: use `versionCheckHook`
Date: Fri, 05 Sep 2025 05:50:10 +0000
Message-ID: <440327.patch.c3c8966e8a10@nixpkgs.nixlore.dev>
In-Reply-To: <440327@nixpkgs.nixlore.dev>
References: <440327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440327/commits/c3c8966e8a1021d47369bdd8ef4afd8a5f048700
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index cd4cfdadf91a..50760dd8d76a 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -12,9 +12,7 @@
   dmidecode,
   bashInteractive,
   nix-update-script,
-  nixosTests,
-  testers,
-  amazon-ssm-agent,
+  versionCheckHook,
 }:
 
 let
@@ -154,14 +152,11 @@ buildGoModule (finalAttrs: {
       --prefix PATH : "${lib.makeBinPath [ bashInteractive ]}"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
   passthru = {
-    tests = {
-      inherit (nixosTests) amazon-ssm-agent;
-      version = testers.testVersion {
-        package = amazon-ssm-agent;
-        command = "amazon-ssm-agent --version";
-      };
-    };
     updateScript = nix-update-script { };
   };
 
