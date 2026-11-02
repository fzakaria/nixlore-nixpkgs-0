From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pay-respects: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:28:28 +0000
Message-ID: <582463.patch.66b1c87597b1@nixpkgs.nixlore.dev>
In-Reply-To: <582463@nixpkgs.nixlore.dev>
References: <582463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582463/commits/66b1c87597b104b9bd03bcce40903c457cf02995
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pay-respects/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index 71749bfd6e86..fcc39f3f565f 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pay-respects";
   version = "0.8.8";
 
+  __structuredAttrs = true;
+
   src = fetchFromCodeberg {
     owner = "iff";
     repo = "pay-respects";
@@ -27,15 +29,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoBuildFlags = [
-    "-p pay-respects"
+    "--package=pay-respects"
   ]
-  ++ lib.optional withRuntimeRules "-p pay-respects-module-runtime-rules"
-  ++ lib.optional withRequestAi "-p pay-respects-module-request-ai";
+  ++ lib.optional withRuntimeRules "--package=pay-respects-module-runtime-rules"
+  ++ lib.optional withRequestAi "--package=pay-respects-module-request-ai";
   cargoTestFlags = [
-    "-p pay-respects"
+    "--package=pay-respects"
   ]
-  ++ lib.optional withRuntimeRules "-p pay-respects-module-runtime-rules"
-  ++ lib.optional withRequestAi "-p pay-respects-module-request-ai";
+  ++ lib.optional withRuntimeRules "--package=pay-respects-module-runtime-rules"
+  ++ lib.optional withRequestAi "--package=pay-respects-module-request-ai";
 
   nativeBuildInputs = [ installShellFiles ];
 
