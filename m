From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] backrest.services.default: add extraPackages
Date: Sun, 12 Jul 2026 11:33:25 +0000
Message-ID: <541020.patch.1ae1a3c27744@nixpkgs.nixlore.dev>
In-Reply-To: <541020@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020/commits/1ae1a3c2774482d885a9509ca67e92bb84fbefbd
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ba/backrest/package.nix |  8 +++++-
 pkgs/by-name/ba/backrest/service.nix | 40 +++++++++++++++++++++-------
 2 files changed, 37 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index f3a15f223d22..2cfc27f6ff2f 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -17,6 +17,8 @@
   versionCheckHook,
   nix-update-script,
   _experimental-update-script-combinators,
+  symlinkJoin,
+  bash,
   nixosTests,
 }:
 let
@@ -199,7 +201,11 @@ buildGoModule (finalAttrs: {
       inherit (nixosTests) backrest-modular;
     };
     services.default = {
-      imports = [ (lib.modules.importApply ./service.nix { }) ];
+      imports = [
+        (lib.modules.importApply ./service.nix {
+          inherit bash symlinkJoin makeBinaryWrapper;
+        })
+      ];
       backrest.package = finalAttrs.finalPackage;
     };
   };
diff --git a/pkgs/by-name/ba/backrest/service.nix b/pkgs/by-name/ba/backrest/service.nix
index 8d5e72e9c152..dd5991c2f182 100644
--- a/pkgs/by-name/ba/backrest/service.nix
+++ b/pkgs/by-name/ba/backrest/service.nix
@@ -1,5 +1,9 @@
 # Non-module dependencies (`importApply`)
-{ }:
+{
+  bash,
+  symlinkJoin,
+  makeBinaryWrapper,
+}:
 
 # Service module
 {
@@ -11,10 +15,27 @@
 let
   inherit (lib)
     getExe
+    literalExpression
     mkOption
     types
     ;
   cfg = config.backrest;
+
+  backrestWrapped = symlinkJoin {
+    name = "backrest-wrapped";
+    paths = [ cfg.package ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/backrest \
+        ${
+          lib.optionalString (cfg.extraPackages != [ ]) "--prefix PATH : ${lib.makeBinPath cfg.extraPackages}"
+        } \
+        --set-default BACKREST_PORT ${cfg.address}:${toString cfg.port} \
+        --set-default BACKREST_DATA ${cfg.dataDir} \
+        ${lib.optionalString (cfg.configPath != null) "--set-default BACKREST_CONFIG ${cfg.configPath}"}
+    '';
+    meta.mainProgram = "backrest";
+  };
 in
 {
   # https://nixos.org/manual/nixos/unstable/#modular-services
@@ -57,20 +78,19 @@ in
         type = types.listOf types.str;
         default = [ ];
       };
+
+      extraPackages = mkOption {
+        description = "Extra packages to add make available to backrest's PATH, useful for backrest hooks.";
+        type = types.listOf types.package;
+        defaultText = literalExpression "[ pkgs.bash ]"; # TODO: can I use pkgs in modular services?
+        default = [ bash ];
+      };
     };
   };
 
   config = {
     process.argv = [
-      (getExe cfg.package)
-      "-bind-address"
-      "${cfg.address}:${toString cfg.port}"
-      "-data-dir"
-      cfg.dataDir
-    ]
-    ++ lib.optionals (cfg.configPath != null) [
-      "-config-file"
-      cfg.configPath
+      (getExe backrestWrapped)
     ]
     ++ cfg.extraArgs;
   }
