From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/portmaster: replace activation script with preStart cleanup
Date: Fri, 28 Aug 2026 09:34:50 +0000
Message-ID: <557325.patch.cc39a2d3ab18@nixpkgs.nixlore.dev>
In-Reply-To: <557325@nixpkgs.nixlore.dev>
References: <557325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557325/commits/cc39a2d3ab184c175cc88f9b7f32014eace7cdb2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #475305.
---
 .../services/networking/portmaster.nix        | 28 ++++++++-----------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index f1adaed9820a..292c98aef5de 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -8,7 +8,6 @@
 
 let
   inherit (lib)
-    boolToString
     concatMapStringsSep
     concatStringsSep
     escapeRegex
@@ -670,18 +669,6 @@ in
       '';
     };
 
-    system.activationScripts.portmaster-cleanup = ''
-      if ${boolToString (!managesConfig)}; then
-        if [ -e ${escapeShellArg runtimeConfigManagedMarkerPath} ]; then
-          ${getExe' pkgs.coreutils "rm"} -f ${escapeShellArg runtimeConfigPath} ${escapeShellArg runtimeConfigManagedMarkerPath}
-        fi
-      fi
-
-      if ${boolToString (!profilesEnabled)}; then
-        ${getExe' pkgs.coreutils "rm"} -f ${escapeShellArg profilesApiKeyPath}
-      fi
-    '';
-
     environment.systemPackages = [ cfg.package ];
 
     boot.kernelModules = [ "nfnetlink_queue" ];
@@ -714,9 +701,18 @@ in
         wantedBy = [ "multi-user.target" ];
         requires = [ "systemd-tmpfiles-setup.service" ];
 
-        preStart = lib.optionalString managesConfig ''
-          ${mergeConfig}
-        '';
+        preStart =
+          lib.optionalString (!managesConfig) ''
+            if [ -e ${escapeShellArg runtimeConfigManagedMarkerPath} ]; then
+              ${getExe' pkgs.coreutils "rm"} -f ${escapeShellArg runtimeConfigPath} ${escapeShellArg runtimeConfigManagedMarkerPath}
+            fi
+          ''
+          + lib.optionalString (!profilesEnabled) ''
+            ${getExe' pkgs.coreutils "rm"} -f ${escapeShellArg profilesApiKeyPath}
+          ''
+          + lib.optionalString managesConfig ''
+            ${mergeConfig}
+          '';
 
         serviceConfig =
           let
