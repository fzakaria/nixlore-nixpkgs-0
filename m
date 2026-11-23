From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: run nvidia-persistenced without root
Date: Mon, 23 Nov 2026 21:38:55 +0000
Message-ID: <592281.patch.d4c4d0bda68c@nixpkgs.nixlore.dev>
In-Reply-To: <592281@nixpkgs.nixlore.dev>
References: <592281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592281/commits/d4c4d0bda68cc37797087e0a58a5d8f2da13ebc3
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvidia-persistenced` ran as root with every capability and scored 9.6 UNSAFE in `systemd-analyze security`. NVIDIA's man page says it can run as an unprivileged user that owns its runtime directory.

Define the unit once for both driver paths. Let systemd create the runtime directory, which replaces the `rm -rf cleanup` and the legacy `/var/run` PID file path.

Assisted-By: Claude Code Opus 5.5
---
 nixos/modules/hardware/video/nvidia.nix | 69 +++++++++++++++++--------
 1 file changed, 47 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 32bb250da94e..3471f57f07f0 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -25,6 +25,51 @@ let
   nvlsmSettingsFormat = pkgs.formats.keyValue {
     mkKeyValue = lib.generators.mkKeyValueDefault { } " ";
   };
+
+  persistencedSandbox = {
+    DynamicUser = true;
+    CapabilityBoundingSet = "";
+    DevicePolicy = "closed";
+    DeviceAllow = [
+      "char-nvidia rw"
+      "char-nvidiactl rw"
+      "char-nvidia-modeset rw"
+    ];
+    PrivateNetwork = true;
+    IPAddressDeny = "any";
+    RestrictAddressFamilies = "AF_UNIX";
+    ProtectHome = true;
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    RestrictNamespaces = true;
+    RestrictRealtime = true;
+    LockPersonality = true;
+    MemoryDenyWriteExecute = true;
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [
+      "@system-service"
+      "~@privileged"
+    ];
+  };
+
+  persistencedService = {
+    description = "NVIDIA Persistence Daemon";
+    wantedBy = [ "multi-user.target" ];
+    serviceConfig = {
+      Type = "forking";
+      Restart = "always";
+      PIDFile = "/run/nvidia-persistenced/nvidia-persistenced.pid";
+      RuntimeDirectory = "nvidia-persistenced";
+      ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
+    }
+    # On cache-coherent GPUs such as Grace Hopper, the daemon needs root to bring GPU memory online through /sys/devices/system/memory.
+    # https://github.com/NVIDIA/nvidia-persistenced/blob/main/nvidia-numa.c
+    // lib.optionalAttrs (!cfg.datacenter.enable) persistencedSandbox;
+  };
 in
 {
   options = {
@@ -827,17 +872,7 @@ in
                 };
               })
               (lib.mkIf cfg.nvidiaPersistenced {
-                "nvidia-persistenced" = {
-                  description = "NVIDIA Persistence Daemon";
-                  wantedBy = [ "multi-user.target" ];
-                  serviceConfig = {
-                    Type = "forking";
-                    Restart = "always";
-                    PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                    ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
-                    ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
-                  };
-                };
+                "nvidia-persistenced" = persistencedService;
               })
               (lib.mkIf cfg.dynamicBoost.enable {
                 "nvidia-powerd" = {
@@ -993,17 +1028,7 @@ in
                     };
                   }
                   (lib.mkIf cfg.nvidiaPersistenced {
-                    "nvidia-persistenced" = {
-                      description = "NVIDIA Persistence Daemon";
-                      wantedBy = [ "multi-user.target" ];
-                      serviceConfig = {
-                        Type = "forking";
-                        Restart = "always";
-                        PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
-                        ExecStart = "${lib.getExe nvidia_x11.persistenced} --verbose";
-                        ExecStopPost = "${pkgs.coreutils}/bin/rm -rf /var/run/nvidia-persistenced";
-                      };
-                    };
+                    "nvidia-persistenced" = persistencedService;
                   })
                 ];
               };
