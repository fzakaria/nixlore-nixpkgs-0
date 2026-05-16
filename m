From: "Devin Droddy" <90054389+justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: option for open kernel modules is no longer nullable
Date: Sat, 16 May 2026 20:24:20 +0000
Message-ID: <521084.patch.cbc0f24b59e6@nixpkgs.nixlore.dev>
In-Reply-To: <521084@nixpkgs.nixlore.dev>
References: <521084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521084/commits/cbc0f24b59e6489091b8b3ab7a072f064bc6e314
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you would get an eval error if it was set to null anyway
---
 nixos/modules/hardware/video/nvidia.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index dc3d6cb134f7..71cd75b31318 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -360,12 +360,8 @@ in
 
       open = lib.mkOption {
         example = true;
-        description = "Whether to enable the open source NVIDIA kernel module.";
-        type = lib.types.nullOr lib.types.bool;
-        default = if lib.versionOlder nvidia_x11.version "560" then false else null;
-        defaultText = lib.literalExpression ''
-          if lib.versionOlder config.hardware.nvidia.package.version "560" then false else null
-        '';
+        description = "Whether to enable the open source NVIDIA kernel module. Must be set.";
+        type = lib.types.bool;
       };
 
       gsp.enable =
@@ -413,13 +409,6 @@ in
               assertion = !(nvidiaEnabled && cfg.datacenter.enable);
               message = "You cannot configure both X11 and Data Center drivers at the same time.";
             }
-            {
-              assertion = cfg.open != null || cfg.datacenter.enable;
-              message = ''
-                You must configure `hardware.nvidia.open` on NVIDIA driver versions >= 560.
-                It is suggested to use the open source kernel modules on Turing or later GPUs (RTX series, GTX 16xx), and the closed source modules otherwise.
-              '';
-            }
             {
               assertion = !cfg.open || (nvidia_x11.open != null);
               message = ''
@@ -428,6 +417,9 @@ in
               '';
             }
           ];
+          warnings = lib.optional (cfg.open && (lib.versionOlder nvidia_x11.version "560")) [
+            "Open kernel modules older than version 560 lack many features and are not recommended for use."
+          ];
           boot = {
             blacklistedKernelModules = [
               "nouveau"
