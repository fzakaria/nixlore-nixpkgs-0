From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/nixos-containers: fix flake container eval
Date: Tue, 08 Sep 2026 11:16:15 +0000
Message-ID: <561227.patch.7657773d5745@nixpkgs.nixlore.dev>
In-Reply-To: <561227@nixpkgs.nixlore.dev>
References: <561227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227/commits/7657773d5745ebb459607f6fe175db28373df064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/commit/4c9db6cedbb2db0d454c1434f9e65f27259240f6#r199475394
---
 nixos/modules/virtualisation/nixos-containers.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 0aee55ccef64..b5469188e81d 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -997,14 +997,21 @@ in
       assertions =
         let
           mapper =
-            name: cfg:
+            name:
+            { cfg, opt }:
             optional (cfg.networkNamespace != null && (cfg.privateNetwork || cfg.interfaces != [ ]))
               "containers.${name}.networkNamespace is mutally exclusive to containers.${name}.privateNetwork and containers.${name}.interfaces."
             ++
-              optional (cfg.config.nix.enable && cfg.config.nix.daemon.enable && !config.nix.daemon.enable)
+              optional
+                (
+                  opt.config.isDefined
+                  && cfg.config.nix.enable
+                  && cfg.config.nix.daemon.enable
+                  && !config.nix.daemon.enable
+                )
                 "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provided it, as option ${options.nix.daemon.enable} is disabled";
         in
-        mkMerge (mapAttrsToList mapper config.containers);
+        mkMerge (lib.attrValues (lib.modules.mapAttrsOfSubmodule mapper options.containers));
     }
 
     (mkIf (config.boot.enableContainers) (
