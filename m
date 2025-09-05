From: "Karun Sandhu" <129101708+MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Fri, 05 Sep 2025 13:29:47 +0000
Message-ID: <440422.patch.55f9a5fd7a0d@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422/commits/55f9a5fd7a0d7b65869e0c8d16c98dddaf7d38ea
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 68ed2cb3a3fb..92026e943ca6 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -736,15 +736,24 @@ in
               (lib.mkIf (cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier) {
                 nvidia-suspend = nvidiaService "suspend";
                 nvidia-hibernate = nvidiaService "hibernate";
+                nvidia-suspend-then-hibernate = (nvidiaService "suspend") // {
+                  description = "NVIDIA system suspend-then-hibernate actions";
+                  before = [ "systemd-suspend-then-hibernate.service" ];
+                  requiredBy = [ "systemd-suspend-then-hibernate.service" ];
+                };
                 nvidia-resume = (nvidiaService "resume") // {
                   before = [ ];
                   after = [
                     "systemd-suspend.service"
                     "systemd-hibernate.service"
+                    "systemd-hybrid-sleep.service"
+                    "systemd-suspend-then-hibernate.service"
                   ];
                   requiredBy = [
                     "systemd-suspend.service"
                     "systemd-hibernate.service"
+                    "systemd-hybrid-sleep.service"
+                    "systemd-suspend-then-hibernate.service"
                   ];
                 };
               })
