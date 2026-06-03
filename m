From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-channel: substitute getent path in preSwitchCheck
Date: Wed, 03 Jun 2026 22:52:17 +0000
Message-ID: <527769.patch.d26feac137fa@nixpkgs.nixlore.dev>
In-Reply-To: <527769@nixpkgs.nixlore.dev>
References: <527769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527769/commits/d26feac137fa87230dd850e42209aa8e1a5ca4a3
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #527658.
---
 nixos/modules/config/nix-channel.nix                 | 11 +++++++++--
 nixos/modules/config/nix-channel/pre-switch-check.sh |  2 +-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 630474f70efe..4d6e19975508 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -6,7 +6,12 @@
   - ./nix.nix
   - ./nix-flakes.nix
 */
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   inherit (lib)
     mkIf
@@ -98,7 +103,9 @@ in
     ];
 
     system.preSwitchChecks.no-nix-channel = mkIf (!cfg.channel.enable) (
-      builtins.readFile ./nix-channel/pre-switch-check.sh
+      lib.replaceStrings [ "@getent@" ] [ (lib.getExe pkgs.getent) ] (
+        builtins.readFile ./nix-channel/pre-switch-check.sh
+      )
     );
   };
 }
diff --git a/nixos/modules/config/nix-channel/pre-switch-check.sh b/nixos/modules/config/nix-channel/pre-switch-check.sh
index b108244b07d3..cf6d3af8395c 100644
--- a/nixos/modules/config/nix-channel/pre-switch-check.sh
+++ b/nixos/modules/config/nix-channel/pre-switch-check.sh
@@ -16,7 +16,7 @@ while IFS=: read -r _ _ _ _ _ home _ ; do
         warn "$home/.nix-defexpr/channels exists, but channels have been disabled."
         explainChannelWarning=1
     fi
-done < <(getent passwd)
+done < <(@getent@ passwd)
 if [[ $explainChannelWarning -eq 1 ]]; then
     echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." >&2
     echo "Delete the above directory or directories to prevent this." >&2
