From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/switchable-system: refuse to activate a system for another cpu family
Date: Sun, 18 Oct 2026 17:36:25 +0000
Message-ID: <575680.patch.434f5c21ee75@nixpkgs.nixlore.dev>
In-Reply-To: <575680@nixpkgs.nixlore.dev>
References: <575680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575680/commits/434f5c21ee753a9809f3f23418e6dd183ac31248
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../system/activation/switchable-system.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 7919cc5804aa..d88f4a427a54 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -73,6 +73,37 @@
 
       build.inhibitSwitch = pkgs.writers.writeJSON "switch-inhibitors" config.system.switch.inhibitors;
 
+      # with binfmt emulation, a foreign system activates fine and then
+      # installs a bootloader the machine cannot start
+      preSwitchChecks.cpuFamily =
+        let
+          inherit (pkgs.stdenv.hostPlatform) system;
+          inherit (pkgs.stdenv.hostPlatform.parsed.cpu) family;
+          sameFamily = lib.attrNames (
+            lib.filterAttrs (_: cpu: cpu.family == family) lib.systems.parse.cpuTypes
+          );
+        in
+        ''
+          booted="/run/booted-system/system"
+          # absent under nixos-enter, e.g. during nixos-install
+          if [ ! -e "$booted" ]; then
+            exit
+          fi
+
+          booted_system="$(< "$booted")"
+          case "''${booted_system%%-*}" in
+            ${lib.concatStringsSep "|" sameFamily}) ;;
+            *)
+              echo "This configuration is for ${system}, but the running system is $booted_system."
+              echo "Activating it would install a bootloader this machine cannot start."
+              echo
+              echo "If you really want to switch into this configuration, then"
+              echo "you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks."
+              exit 1
+              ;;
+          esac
+        '';
+
       preSwitchChecks.switchInhibitors =
         let
           jq = lib.getExe pkgs.jq;
