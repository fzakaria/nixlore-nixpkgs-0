From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nvidia-container-toolkit: wait for all device nodes to be present"
Date: Fri, 21 Nov 2025 10:04:57 +0000
Message-ID: <463702.patch.c94dd0f69e21@nixpkgs.nixlore.dev>
In-Reply-To: <463702@nixpkgs.nixlore.dev>
References: <463702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463702/commits/c94dd0f69e216e2e71b7661119d96daec1bcc583
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4edae1724d14cef30ce2e5617e28f5d4b0135724.

Reason for revert: this is breaking the booting of machines that have
the nvidia-container-toolkit service enabled.
---
 .../nvidia-container-toolkit/default.nix      | 39 +------------------
 1 file changed, 1 insertion(+), 38 deletions(-)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index cdfa8f6b5123..55099dc4bffb 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -289,6 +289,7 @@
 
       systemd.services.nvidia-container-toolkit-cdi-generator = {
         description = "Container Device Interface (CDI) for Nvidia generator";
+        after = [ "systemd-udev-settle.service" ];
         requiredBy = lib.mkMerge [
           (lib.mkIf config.virtualisation.docker.enable [ "docker.service" ])
           (lib.mkIf config.virtualisation.podman.enable [ "podman.service" ])
@@ -297,44 +298,6 @@
         serviceConfig = {
           RuntimeDirectory = "cdi";
           RemainAfterExit = true;
-          ExecStartPre = pkgs.writeShellScript "wait-for-nvidia-devices" ''
-            set -eu
-
-            gpus_dir="/proc/driver/nvidia/gpus"
-            max_wait_seconds=60
-
-            if [ ! -d "$gpus_dir" ]; then
-              echo "wait-for-nvidia-devices: $gpus_dir does not exist; nothing to wait for."
-              exit 0
-            fi
-
-            gpu_count=$(find "$gpus_dir" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l | tr -d ' ')
-
-            if [ "$gpu_count" -eq 0 ]; then
-              echo "wait-for-nvidia-devices: no GPU entries found in $gpus_dir; nothing to wait for."
-              exit 0
-            fi
-
-            echo "wait-for-nvidia-devices: expecting $gpu_count /dev/nvidiaN device node(s)."
-
-            elapsed=0
-            while true; do
-              dev_count=$(find /dev -mindepth 1 -maxdepth 1 -type c -regex '.*/nvidia[0-9]+' 2>/dev/null | wc -l | tr -d ' ')
-
-              if [ "$dev_count" -eq "$gpu_count" ]; then
-                echo "wait-for-nvidia-devices: found $dev_count matching device node(s)."
-                exit 0
-              fi
-
-              if [ "$elapsed" -ge "$max_wait_seconds" ]; then
-                echo "wait-for-nvidia-devices: timed out after $max_wait_seconds seconds; expected $gpu_count node(s) but found $dev_count." >&2
-                exit 1
-              fi
-
-              sleep 1
-              elapsed=$((elapsed + 1))
-            done
-          '';
           ExecStart =
             let
               script = pkgs.callPackage ./cdi-generate.nix {
