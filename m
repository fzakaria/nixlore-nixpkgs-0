From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-ide: fix agent startup on Linux
Date: Tue, 17 Nov 2026 10:15:10 +0000
Message-ID: <589441.patch.bc6df77af83a@nixpkgs.nixlore.dev>
In-Reply-To: <589441@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441/commits/bc6df77af83ae04faa44ae91ef0f0683dfae78c4
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/an/antigravity-ide/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
index a220d9ca607a..04ef5146d217 100644
--- a/pkgs/by-name/an/antigravity-ide/package.nix
+++ b/pkgs/by-name/an/antigravity-ide/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildVscode,
   fetchurl,
+  antigravity-cli,
   writeShellScript,
   coreutils,
   commandLineArgs ? "",
@@ -15,6 +16,7 @@ let
   source =
     information.sources."${hostPlatform.system}"
       or (throw "antigravity-ide: unsupported system ${hostPlatform.system}");
+  src = fetchurl { inherit (source) url sha256; };
 in
 buildVscode {
   inherit commandLineArgs useVSCodeRipgrep;
@@ -27,10 +29,27 @@ buildVscode {
   libraryName = "antigravity-ide";
   iconName = "antigravity-ide";
 
-  src = fetchurl { inherit (source) url sha256; };
+  inherit src;
 
   sourceRoot = if hostPlatform.isDarwin then "Antigravity IDE.app" else "Antigravity IDE";
 
+  extraPostPatch = lib.optionalString hostPlatform.isLinux ''
+    # Use the preinstalled agy path outside Cloud Workstations as well.
+    substituteInPlace resources/app/extensions/agy/vscode/extension.js \
+      --replace-fail 'CDE_PREINSTALLED_BINARY_PATH="/usr/bin/agy"' \
+        'CDE_PREINSTALLED_BINARY_PATH="${lib.getExe antigravity-cli}"' \
+      --replace-fail 'qa.CdeAuthService.getInstance().isCdeEnvironment()&&(0,na.existsSync)(a)?a:Ac()' \
+        '(0,na.existsSync)(a)?a:Ac()' \
+      --replace-fail 'if(qa.CdeAuthService.getInstance().isCdeEnvironment()){let kc=' \
+        '{let kc='
+  '';
+
+  extraWrapperArgs = lib.optionals hostPlatform.isLinux [
+    "--set"
+    "ANTIGRAVITY_PERIODIC_UPDATE_CHECK_INTERVAL_MS"
+    "0"
+  ];
+
   tests = { };
   updateScript = ./update.js;
 
