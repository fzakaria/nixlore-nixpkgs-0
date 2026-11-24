From: "Oleksandr Samuskov" <djkeybox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: support suspend-then-hibernate and hybrid-sleep sleep states
Date: Tue, 24 Nov 2026 10:13:12 +0000
Message-ID: <592513.patch.66b987ec3732@nixpkgs.nixlore.dev>
In-Reply-To: <592513@nixpkgs.nixlore.dev>
References: <592513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592513/commits/66b987ec37324790a3a0fe26e1a1898b9ddbacef
X-GitHub-Login: djkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix      | 34 ++++++++++++++------
 pkgs/os-specific/linux/nvidia-x11/builder.sh |  2 +-
 2 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 32bb250da94e..1026a44585c8 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -793,6 +793,12 @@ in
               ''
             );
 
+          environment.etc."systemd/system-sleep/nvidia" =
+            lib.mkIf (cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier)
+              {
+                source = "${nvidia_x11.out}/lib/systemd/system-sleep/nvidia";
+              };
+
           systemd.packages = lib.optional (
             cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier
           ) nvidia_x11.out;
@@ -801,7 +807,10 @@ in
             let
               nvidiaService = state: {
                 description = "NVIDIA system ${state} actions";
-                path = [ pkgs.kbd ];
+                path = [
+                  pkgs.coreutils
+                  pkgs.kbd
+                ];
                 serviceConfig = {
                   Type = "oneshot";
                   ExecStart = "${nvidia_x11.out}/bin/nvidia-sleep.sh '${state}'";
@@ -809,21 +818,26 @@ in
                 before = [ "systemd-${state}.service" ];
                 requiredBy = [ "systemd-${state}.service" ];
               };
+              suspendUnits = [
+                "systemd-suspend.service"
+                "systemd-suspend-then-hibernate.service"
+                "systemd-hybrid-sleep.service"
+              ];
+              resumeUnits = suspendUnits ++ [
+                "systemd-hibernate.service"
+              ];
             in
             lib.mkMerge [
               (lib.mkIf (cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier) {
-                nvidia-suspend = nvidiaService "suspend";
                 nvidia-hibernate = nvidiaService "hibernate";
+                nvidia-suspend = (nvidiaService "suspend") // {
+                  before = suspendUnits;
+                  requiredBy = suspendUnits;
+                };
                 nvidia-resume = (nvidiaService "resume") // {
                   before = [ ];
-                  after = [
-                    "systemd-suspend.service"
-                    "systemd-hibernate.service"
-                  ];
-                  requiredBy = [
-                    "systemd-suspend.service"
-                    "systemd-hibernate.service"
-                  ];
+                  after = resumeUnits;
+                  requiredBy = resumeUnits;
                 };
               })
               (lib.mkIf cfg.nvidiaPersistenced {
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 65daf1afebb4..4cd3178c347b 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -35,7 +35,7 @@ installPhase() {
         mv systemd/nvidia-sleep.sh ./
     fi
     if [ -e nvidia-sleep.sh ]; then
-        sed -E 's#(PATH=).*#\1"$PATH"#' nvidia-sleep.sh > nvidia-sleep.sh.fixed
+        sed -E 's#(PATH=).*#\1"$PATH":'"$out"'/bin:'"$coreutils"'/bin:'"$kbd"'/bin#' nvidia-sleep.sh > nvidia-sleep.sh.fixed
         install -Dm755 nvidia-sleep.sh.fixed $out/bin/nvidia-sleep.sh
     fi
 
