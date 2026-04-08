From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/beszel.agent: fix GPU monitoring and expose SKIP_GPU
Date: Wed, 08 Apr 2026 22:23:39 +0000
Message-ID: <508090.patch.cefee7ffe5e8@nixpkgs.nixlore.dev>
In-Reply-To: <508090@nixpkgs.nixlore.dev>
References: <508090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090/commits/cefee7ffe5e8fe05a3164c61b8f1cca08a49ce79
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `PrivateDevices=true`, systemd mounts an isolated `/dev` namespace,
blocking access to physical hardware nodes (like `/dev/nvidia0` or
`/dev/dri/`). This broke the agent's ability to collect GPU metrics out
of the box unless `smartmon` happened to be enabled.

This commit exposes the upstream `SKIP_GPU` environment variable in the
module's environment submodule (defaulting to `false` to match upstream
behavior) and uses it to conditionally toggle systemd sandboxing.

`PrivateDevices` are now disabled by default to allow hardware
observability, but will tightly sandbox the service if both
`smartmon.enable = false` and `environment.SKIP_GPU = true`.

Additionally, when `SKIP_GPU = true`, hardware diagnostic tools (e.g.,
`nvidia-smi`, `intel-gpu-tools`) are excluded from the service's `path`.
This trims unused packages from the system closure, saving disk space
when GPU monitoring is explicitly disabled.
---
 .../services/monitoring/beszel-agent.nix      | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index 756d729f8cef..df31fece9c93 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -60,6 +60,14 @@ in
               Enabling this option will skip systemd tracking and its setup in NixOS.
             '';
           };
+          SKIP_GPU = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether to disable GPU monitoring.
+              Enabling this option will skip GPU tracking.
+            '';
+          };
         };
       };
       default = { };
@@ -137,15 +145,17 @@ in
         cfg.extraPath
         ++ lib.optionals cfg.smartmon.enable [ cfg.smartmon.package ]
         ++ lib.optionals config.boot.zfs.enabled [ config.boot.zfs.package ]
-        ++ lib.optionals (builtins.elem "nvidia" config.services.xserver.videoDrivers) [
-          (lib.getBin config.hardware.nvidia.package)
-        ]
-        ++ lib.optionals (builtins.elem "amdgpu" config.services.xserver.videoDrivers) [
-          (lib.getBin pkgs.rocmPackages.rocm-smi)
-        ]
-        ++ lib.optionals (builtins.elem "intel" config.services.xserver.videoDrivers) [
-          (lib.getBin pkgs.intel-gpu-tools)
-        ];
+        ++ lib.optionals (!cfg.environment.SKIP_GPU) (
+          lib.optionals (builtins.elem "nvidia" config.services.xserver.videoDrivers) [
+            (lib.getBin config.hardware.nvidia.package)
+          ]
+          ++ lib.optionals (builtins.elem "amdgpu" config.services.xserver.videoDrivers) [
+            (lib.getBin pkgs.rocmPackages.rocm-smi)
+          ]
+          ++ lib.optionals (builtins.elem "intel" config.services.xserver.videoDrivers) [
+            (lib.getBin pkgs.intel-gpu-tools)
+          ]
+        );
 
       serviceConfig = {
         ExecStart = ''
@@ -183,7 +193,7 @@ in
 
         LockPersonality = true;
         NoNewPrivileges = !cfg.smartmon.enable;
-        PrivateDevices = !cfg.smartmon.enable && !config.boot.zfs.enabled;
+        PrivateDevices = !cfg.smartmon.enable && !config.boot.zfs.enabled && cfg.environment.SKIP_GPU;
         PrivateTmp = true;
         PrivateUsers = !cfg.smartmon.enable && !config.boot.zfs.enabled && !cfg.environment.SKIP_SYSTEMD;
         ProtectClock = true;
