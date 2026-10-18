From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lix: support experimental RPC
Date: Sun, 18 Oct 2026 18:30:24 +0000
Message-ID: <575698.patch.e73ab0e9a1c6@nixpkgs.nixlore.dev>
In-Reply-To: <575698@nixpkgs.nixlore.dev>
References: <575698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575698/commits/e73ab0e9a1c6c6c34d44a1bca063137b0b027e40
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabled via `experimental-features` on 2.96, enable the respective
units.

Also verified via

      imports = [
        (import ../../../lix/nix-support/modules/nixos.nix {
          lix-overlay = _: _: {};
        })
      ];
      lix.enableRpc = true;

that this doesn't conflict with the upstream Lix module[1].

[1] https://git.lix.systems/lix-project/lix/src/branch/release-2.96/nix-support/modules/nixos.nix
---
 nixos/modules/programs/lix.nix | 27 ++++++++++++++++++++++++++-
 nixos/tests/lix.nix            | 13 ++++++++++++-
 2 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
index 4c8da7e994ce..81862fe82b00 100644
--- a/nixos/modules/programs/lix.nix
+++ b/nixos/modules/programs/lix.nix
@@ -29,6 +29,11 @@ let
     };
   };
 
+  enableExperimentalRpc = builtins.elem "rpc-sockets" (
+    config.nix.settings.experimental-features or [ ]
+    ++ config.nix.settings.extra-experimental-features or [ ]
+  );
+
 in
 
 {
@@ -42,6 +47,10 @@ in
       }
     ];
 
+    warnings = lib.mkIf (enableExperimentalRpc && lib.versionOlder nixPackage.version "2.96") [
+      "Lix: selected experimental feature 'rpc-sockets', but Lix version ${nixPackage.version} doesn't support it."
+    ];
+
     # Require the tun kernel module for pasta, can be disabled if pasta is not used.
     boot.kernelModules.tun = lib.mkDefault true;
 
@@ -101,6 +110,22 @@ in
     ];
 
     # Set up the environment variables for running Nix.
-    environment.sessionVariables = cfg.envVars;
+    environment.sessionVariables =
+      cfg.envVars
+      // lib.optionalAttrs enableExperimentalRpc {
+        NIX_REMOTE = "daemon?protocol=any";
+      };
+
+    systemd.sockets."lix-daemon-xp1".wantedBy = lib.mkIf enableExperimentalRpc [ "sockets.target" ];
+
+    systemd.services."lix-daemon-xp1@" = lib.mkIf enableExperimentalRpc (
+      lib.mkMerge [
+        commonNixDaemonConfig
+        {
+          # Do not kill daemons in flight.
+          restartIfChanged = false;
+        }
+      ]
+    );
   };
 }
diff --git a/nixos/tests/lix.nix b/nixos/tests/lix.nix
index 7d3317528bda..3cc46d9c7778 100644
--- a/nixos/tests/lix.nix
+++ b/nixos/tests/lix.nix
@@ -1,6 +1,5 @@
 { ... }: {
   name = "lix";
-
   nodes.machine = { pkgs, ... }: {
     nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
@@ -14,10 +13,22 @@
         system = "${pkgs.stdenv.hostPlatform.system}";
       }
     '';
+
+    specialisation.experimental-rpc.configuration = { pkgs, lib, ... }: {
+      nix.settings.experimental-features = [
+        "rpc-sockets"
+        "nix-command"
+      ];
+      nix.package = lib.mkForce pkgs.lixPackageSets.lix_2_96.lix;
+    };
   };
   testScript = ''
     start_all()
     machine.wait_for_unit("sockets.target")
     machine.succeed("NIX_REMOTE=daemon nix-build /etc/test.nix")
+
+    with subtest("experimental-rpc"):
+      machine.succeed("/run/current-system/specialisation/experimental-rpc/bin/switch-to-configuration test")
+      machine.succeed("NIX_REMOTE='daemon?protocol=lix-xp-1' nix store ping")
   '';
 }
