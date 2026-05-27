From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] strichliste: 2.0.1 -> 2.1.0
Date: Wed, 27 May 2026 18:33:25 +0000
Message-ID: <524950.patch.c1f4b82c3f52@nixpkgs.nixlore.dev>
In-Reply-To: <524950@nixpkgs.nixlore.dev>
References: <524950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524950/commits/c1f4b82c3f521a8e0d9d9947c5d64c454adcd450
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/strichliste/strichliste/releases/tag/v2.1.0
https://github.com/strichliste/strichliste-web-frontend/releases/tag/v2.1.0

Co-Authored-By: Micha Ober <git@ober-mail.de>
---
 .../modules/services/web-apps/strichliste.nix | 38 +++++++++++--------
 pkgs/by-name/st/strichliste/frontend.nix      |  8 ++--
 pkgs/by-name/st/strichliste/package.nix       |  8 ++--
 3 files changed, 32 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-apps/strichliste.nix b/nixos/modules/services/web-apps/strichliste.nix
index 4f7db7cd31da..e32a2a169169 100644
--- a/nixos/modules/services/web-apps/strichliste.nix
+++ b/nixos/modules/services/web-apps/strichliste.nix
@@ -246,6 +246,16 @@ in
               };
             };
 
+            splitInvoice = {
+              enabled = mkOption {
+                type = types.bool;
+                default = true;
+                description = ''
+                  Whether to allow splitting invoices.
+                '';
+              };
+            };
+
             transaction = {
               enabled = mkOption {
                 type = types.bool;
@@ -464,26 +474,22 @@ in
         wants = unitDependencies;
         after = unitDependencies;
         inherit (cfg) environment;
-        preStart = ''
-          set -ex
-          if [ ! -e "/var/lib/strichliste/.db-init" ]; then
-            ${lib.optionalString (lib.hasInfix "sqlite" cfg.environment.DATABASE_URL) ''
-              ${lib.getExe cfg.packages.backend} doctrine:database:create
-            ''}
-            ${lib.getExe cfg.packages.backend} doctrine:schema:create
-            touch "/var/lib/strichliste/.db-init"
-          fi
-        '';
         serviceConfig = {
-          Type = "exec";
+          Type = "oneshot";
           User = "strichliste";
           Group = "strichliste";
           EnvironmentFile = cfg.environmentFiles;
-          ExecStart = toString [
-            (lib.getExe cfg.packages.backend)
-            "doctrine:migrations:migrate"
-            "--allow-no-migration"
-            "--no-interaction"
+          ExecStart = map toString [
+            [
+              (lib.getExe cfg.packages.backend)
+              "cache:clear"
+            ]
+            [
+              (lib.getExe cfg.packages.backend)
+              "doctrine:migrations:migrate"
+              "--allow-no-migration"
+              "--no-interaction"
+            ]
           ];
         };
       };
diff --git a/pkgs/by-name/st/strichliste/frontend.nix b/pkgs/by-name/st/strichliste/frontend.nix
index a30c4fff3766..21c37325772f 100644
--- a/pkgs/by-name/st/strichliste/frontend.nix
+++ b/pkgs/by-name/st/strichliste/frontend.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "strichliste-frontend";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "strichliste";
     repo = "strichliste-web-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fi4pz3ylWyC4yvDWsK2Rvv8KDaXeHNVz0jY6PpF07hE=";
+    hash = "sha256-LzTdFYuIIFmAVuHtGjljqSBZGEPibwXcK5WuYB6ELNg=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
@@ -39,5 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
-  inherit meta;
+  meta = meta // {
+    changelog = "https://github.com/strichliste/strichliste-web-frontend/releases/tag/${finalAttrs.src.tag}";
+  };
 })
diff --git a/pkgs/by-name/st/strichliste/package.nix b/pkgs/by-name/st/strichliste/package.nix
index d26d2dfef174..f81fceed7452 100644
--- a/pkgs/by-name/st/strichliste/package.nix
+++ b/pkgs/by-name/st/strichliste/package.nix
@@ -9,17 +9,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "strichliste-backend";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "strichliste";
     repo = "strichliste-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yI20cUp19ehtOnWdu+MItwgOlNDnt1VK3giInaTQQ4Y=";
+    hash = "sha256-ps0IJBXVchPaW2Tx4rfD02EFYiv3oTyaNB6/V7txeM0=";
   };
 
-  vendorHash = "sha256-vYPjUaNIf62GoKXopC4nGqIa+Z3C8Q5dnX9FPvM1Ers=";
+  vendorHash = "sha256-PLq+XiZIJyyzVq+87timGO/jbPB4ZYQqSZilZMIE4Cw=";
   composerNoDev = true;
+  composerNoPlugins = false;
   composerStrictValidation = false;
 
   postPatch = ''
@@ -45,6 +46,7 @@ php.buildComposerProject2 (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/strichliste/strichliste/releases/tag/${finalAttrs.src.tag}";
     description = "strichliste is a tool to replace a tally sheet.";
     homepage = "https://www.strichliste.org/";
     license = lib.licenses.mit;
