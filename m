From: "kintrix007" <60898798+kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] pay-respects: Add default parameters to allow configuring the build
Date: Wed, 02 Sep 2026 23:15:28 +0000
Message-ID: <559318.patch.6a07e8436fa6@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/6a07e8436fa68515bbe341613d131bd6717b6b3d
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added parameters:
`withRuntimeRules`: build with the runtime-rules module (default: yes)
`withRequestAi`: build with the request-ai module (default: yes)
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
