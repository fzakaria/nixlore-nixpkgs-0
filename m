From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viddy: add versionCheckHook
Date: Mon, 22 Jun 2026 14:28:07 +0000
Message-ID: <534266.patch.587e146b5779@nixpkgs.nixlore.dev>
In-Reply-To: <534266@nixpkgs.nixlore.dev>
References: <534266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534266/commits/587e146b57791963df056d99273b6c94899d8f16
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix update date by re-running updateScript
- tag -> rev
- fix changelog url
- add __structuredAttrs

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/vi/viddy/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/viddy/package.nix b/pkgs/by-name/vi/viddy/package.nix
index def486b62e13..b27c75d4a0fe 100644
--- a/pkgs/by-name/vi/viddy/package.nix
+++ b/pkgs/by-name/vi/viddy/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -11,26 +12,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "sachaos";
     repo = "viddy";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RyPG8OAg3i9N2Fq5Hij48wMvfQuTNmJFpatvB3HbXKg=";
   };
 
   cargoHash = "sha256-P+TtxV2kuHeBHr8GQeJ0VWPkjimfcAtBUFt0z79ML6A=";
 
-  env.VERGEN_BUILD_DATE = "2024-11-28"; # managed via the update script
-  env.VERGEN_GIT_DESCRIBE = "Nixpkgs";
+  __structuredAttrs = true;
 
-  passthru.updateScript.command = [ ./update.sh ];
+  env = {
+    VERGEN_BUILD_DATE = "2026-06-14"; # managed via the update script
+    VERGEN_GIT_DESCRIBE = "Nixpkgs";
+  };
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "-V";
+  versionCheckKeepEnvironment = [ "VIDDY_DATA" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  preInstallCheck = ''
+    export VIDDY_DATA="$PWD";
+  '';
+
+  passthru.updateScript = ./update.sh;
 
   meta = {
+    changelog = "https://github.com/sachaos/viddy/releases/tag/${finalAttrs.src.rev}";
     description = "Modern `watch` command";
-    changelog = "https://github.com/sachaos/viddy/releases";
     homepage = "https://github.com/sachaos/viddy";
     license = lib.licenses.mit;
+    mainProgram = "viddy";
     maintainers = with lib.maintainers; [
       j-hui
       phanirithvij
     ];
-    mainProgram = "viddy";
   };
 })
