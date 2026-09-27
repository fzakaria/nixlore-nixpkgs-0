From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dockerRegistry: use types.submodule+freeformType for extraConfig
Date: Sun, 27 Sep 2026 12:08:55 +0000
Message-ID: <567462.patch.d8ba72827ec2@nixpkgs.nixlore.dev>
In-Reply-To: <567462@nixpkgs.nixlore.dev>
References: <567462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567462/commits/d8ba72827ec2d444fa7601101357a8b700f28a89
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to use priority overriding in extraConfig options.
In a future step, this can be made fully RFC42 compliant.
---
 nixos/modules/services/misc/docker-registry.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
index 860128aa163f..27dbe4dd6ee9 100644
--- a/nixos/modules/services/misc/docker-registry.nix
+++ b/nixos/modules/services/misc/docker-registry.nix
@@ -28,6 +28,7 @@ let
     };
   };
 
+  settingsFormat = pkgs.formats.json { };
   configFile = cfg.configFile;
 in
 {
@@ -95,14 +96,20 @@ in
         }
       '';
       default = { };
-      type = lib.types.attrs;
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+      };
     };
 
     configFile = lib.mkOption {
-      default = pkgs.writeText "docker-registry-config.yml" (
-        builtins.toJSON (lib.recursiveUpdate registryConfig cfg.extraConfig)
+      default = settingsFormat.generate "docker-registry-config.yml" (
+        lib.recursiveUpdate registryConfig cfg.extraConfig
       );
-      defaultText = lib.literalExpression ''pkgs.writeText "docker-registry-config.yml" "# my custom docker-registry-config.yml ..."'';
+      defaultText = lib.literalExpression ''
+        (pkgs.formats.json { }).generate "docker-registry-config.yml" (
+          lib.recursiveUpdate registryDefaultConfig config.services.dockerRegistry.extraConfig
+        )
+      '';
       description = ''
         Path to CNCF distribution config file.
 
