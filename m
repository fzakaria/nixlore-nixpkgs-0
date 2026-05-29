From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nvidia: set default for prime.offload.enable properly
Date: Fri, 29 May 2026 08:10:24 +0000
Message-ID: <525475.patch.7752628bc46d@nixpkgs.nixlore.dev>
In-Reply-To: <525475@nixpkgs.nixlore.dev>
References: <525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525475/commits/7752628bc46d8b0d25e2a28bd0a7cb709bfbe91b
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 6fa802bfa911..0fc17fe761c8 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -208,14 +208,19 @@ in
         configuring X to allow external NVIDIA GPUs when using Prime [Reverse] sync optimus
       '';
 
-      prime.offload.enable = lib.mkEnableOption ''
-        render offload support using the NVIDIA proprietary driver via PRIME.
+      prime.offload.enable =
+        lib.mkEnableOption ''
+          render offload support using the NVIDIA proprietary driver via PRIME.
 
-        If this is enabled, then the bus IDs of the NVIDIA and Intel/AMD GPUs have to
-        be specified ({option}`hardware.nvidia.prime.nvidiaBusId` and
-        {option}`hardware.nvidia.prime.intelBusId` or
-        {option}`hardware.nvidia.prime.amdgpuBusId`)
-      '';
+          If this is enabled, then the bus IDs of the NVIDIA and Intel/AMD GPUs have to
+          be specified ({option}`hardware.nvidia.prime.nvidiaBusId` and
+          {option}`hardware.nvidia.prime.intelBusId` or
+          {option}`hardware.nvidia.prime.amdgpuBusId`)
+        ''
+        // {
+          default = reverseSyncCfg.enable;
+          defaultText = lib.literalExpression "config.hardware.nvidia.prime.reverseSync.enable";
+        };
 
       prime.offload.enableOffloadCmd = lib.mkEnableOption ''
         adding a `nvidia-offload` convenience script to {option}`environment.systemPackages`
@@ -596,9 +601,6 @@ in
           # - Configure the display manager to run specific `xrandr` commands which will
           #   configure/enable displays connected to the Intel iGPU / AMD APU.
 
-          # reverse sync implies offloading
-          hardware.nvidia.prime.offload.enable = lib.mkDefault reverseSyncCfg.enable;
-
           services.xserver.drivers =
             lib.optional primeEnabled {
               name = igpuDriver;
