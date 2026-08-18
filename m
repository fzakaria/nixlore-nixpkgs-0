From: "kintrix007" <60898798+kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pay-respects: Add default parameters to allow configuring the build
Date: Tue, 18 Aug 2026 03:41:30 +0000
Message-ID: <553791.patch.3a5375356521@nixpkgs.nixlore.dev>
In-Reply-To: <553791@nixpkgs.nixlore.dev>
References: <553791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553791/commits/3a537535652108285ad1d981e15dfa6f40922a6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added parameters:
`withRuntimeRules`: build with the runtime-rules module (default: yes)
`withRequestAi`: build with the request-ai module (default: yes)

(cherry picked from commit 3c012fc27ee3767d1f49992693b8328a06996dda)
---
 pkgs/by-name/pa/pay-respects/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index 26ec9b34cc7b..358bf3ed96fe 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -3,6 +3,8 @@
   fetchFromCodeberg,
   rustPlatform,
   versionCheckHook,
+  withRuntimeRules ? true,
+  withRequestAi ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pay-respects";
@@ -25,14 +27,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [
     "-p pay-respects"
-    "-p pay-respects-module-runtime-rules"
-    "-p pay-respects-module-request-ai"
-  ];
+  ]
+  ++ lib.optional withRuntimeRules "-p pay-respects-module-runtime-rules"
+  ++ lib.optional withRequestAi "-p pay-respects-module-request-ai";
   cargoTestFlags = [
     "-p pay-respects"
-    "-p pay-respects-module-runtime-rules"
-    "-p pay-respects-module-request-ai"
-  ];
+  ]
+  ++ lib.optional withRuntimeRules "-p pay-respects-module-runtime-rules"
+  ++ lib.optional withRequestAi "-p pay-respects-module-request-ai";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
