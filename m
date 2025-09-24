From: "Georg Krause" <mail@georg-krause.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Wed, 24 Sep 2025 10:19:00 +0000
Message-ID: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
In-Reply-To: <445757@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757/commits/a9bc073dc5920ae316063f9019b2d1821ec5e21b
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docker module already has an option to periodically prune docker
resources, but docker-rootless did not. Add autoPrune to the rootless
module using the shared implementation from docker-autoprune-lib.nix,
so it gets the same options as the rootful one, including
autoPrune.allVolumes.{enable,flags} and the matching assertion.

The prune service and timer are user units. They point DOCKER_HOST at
the user's rootless socket and set ConditionUser=!root, as the rootless
daemon does not run for root.

Assisted-by: claude-opus-5-5
---
 .../virtualisation/docker-rootless.nix        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
index 92f8d132e923..6b80cc931248 100644
--- a/nixos/modules/virtualisation/docker-rootless.nix
+++ b/nixos/modules/virtualisation/docker-rootless.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
@@ -10,6 +11,7 @@ let
   proxy_env = config.networking.proxy.envVars;
   settingsFormat = pkgs.formats.json { };
   daemonSettingsFile = settingsFormat.generate "daemon.json" cfg.daemon.settings;
+  autoPrune = import ./docker-autoprune-lib.nix { inherit lib utils; };
 
 in
 
@@ -58,6 +60,8 @@ in
         Extra packages to add to PATH for the docker daemon process.
       '';
     };
+
+    autoPrune = autoPrune.mkOptions "virtualisation.docker.rootless";
   };
 
   ###### implementation
@@ -101,6 +105,26 @@ in
         StartLimitBurst = 3;
       };
     };
+
+    systemd.user.services.docker-prune = lib.mkMerge [
+      (autoPrune.mkService {
+        inherit (cfg) package autoPrune;
+      })
+      {
+        environment.DOCKER_HOST = "unix://%t/docker.sock";
+        # docker-rootless doesn't support running as root.
+        unitConfig.ConditionUser = "!root";
+      }
+    ];
+
+    systemd.user.timers.docker-prune = lib.mkIf cfg.autoPrune.enable (
+      lib.mkMerge [
+        (autoPrune.mkTimer cfg.autoPrune)
+        { unitConfig.ConditionUser = "!root"; }
+      ]
+    );
+
+    assertions = autoPrune.mkAssertions "virtualisation.docker.rootless" cfg.autoPrune;
   };
 
 }
