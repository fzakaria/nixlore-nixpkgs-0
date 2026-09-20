From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nspawn: pass extraFlags through the argv array
Date: Sun, 20 Sep 2026 16:49:02 +0000
Message-ID: <565286.patch.188fbf34237c@nixpkgs.nixlore.dev>
In-Reply-To: <565286@nixpkgs.nixlore.dev>
References: <565286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565286/commits/188fbf34237c075c144694356afd7fa74d3a1f57
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve each argument including embedded spaces when invoking nspawn.

Assisted-by: OpenCode (Grok 4.6)
Assisted-by: ChatGPT (GPT-6)
---
 nixos/modules/virtualisation/nixos-containers.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index a4e14288fbde..5f1f9e60ab79 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -170,6 +170,7 @@ let
     fi
 
     extraFlags+=(${lib.escapeShellArgs (mapAttrsToList nspawnExtraVethArgs cfg.extraVeths)})
+    extraFlags+=(${lib.escapeShellArgs cfg.extraFlags})
 
     for iface in ''${INTERFACES-}; do
       extraFlags+=("--network-interface=$iface")
@@ -517,6 +518,7 @@ let
 
   dummyConfig = {
     extraVeths = { };
+    extraFlags = [ ];
     additionalCapabilities = [ ];
     ephemeral = false;
     timeoutStartSec = "1min";
@@ -1215,10 +1217,7 @@ in
                 ${optionalString cfg.autoStart ''
                   AUTO_START=1
                 ''}
-                EXTRA_NSPAWN_FLAGS="${
-                  mkBindFlags cfg.bindMounts
-                  + optionalString (cfg.extraFlags != [ ]) (" " + concatStringsSep " " cfg.extraFlags)
-                }"
+                EXTRA_NSPAWN_FLAGS="${mkBindFlags cfg.bindMounts}"
               '';
             }
           ) config.containers;
