From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endlessh: modernize
Date: Wed, 19 Aug 2026 00:57:17 +0000
Message-ID: <554138.patch.45b6a52250da@nixpkgs.nixlore.dev>
In-Reply-To: <554138@nixpkgs.nixlore.dev>
References: <554138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554138/commits/45b6a52250da7f69804914723ad2a43451177283
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/en/endlessh/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/en/endlessh/package.nix b/pkgs/by-name/en/endlessh/package.nix
index 474217993cd7..fe3b4dcecf98 100644
--- a/pkgs/by-name/en/endlessh/package.nix
+++ b/pkgs/by-name/en/endlessh/package.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  testers,
-  endlessh,
+  versionCheckHook,
   nixosTests,
 }:
 
@@ -11,21 +10,24 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "endlessh";
   version = "1.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "skeeto";
     repo = "endlessh";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-yHQzDrjZycDL/2oSQCJjxbZQJ30FoixVG1dnFyTKPH4=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
   passthru.tests = {
     inherit (nixosTests) endlessh;
-    version = testers.testVersion {
-      package = endlessh;
-      command = "endlessh -V";
-    };
   };
 
   meta = {
