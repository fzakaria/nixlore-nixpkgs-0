From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nvidia: check for suspend-then-hibernate capability befor using the nvidia suspend-then-hibernate service
Date: Fri, 05 Sep 2025 13:29:48 +0000
Message-ID: <440422.patch.93f4d55ac688@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422/commits/93f4d55ac688839eeea8a1e504ca6d744d3d133a
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 92026e943ca6..b28a07816ed6 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -736,8 +736,16 @@ in
               (lib.mkIf (cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier) {
                 nvidia-suspend = nvidiaService "suspend";
                 nvidia-hibernate = nvidiaService "hibernate";
-                nvidia-suspend-then-hibernate = (nvidiaService "suspend") // {
+                nvidia-suspend-then-hibernate = {
                   description = "NVIDIA system suspend-then-hibernate actions";
+                  path = [ pkgs.kbd ];
+                  serviceConfig = {
+                    Type = "oneshot";
+                    ExecStart = [
+                      "${nvidia_x11.out}/bin/nvidia-sleep.sh 'is-suspend-then-hibernate-supported'"
+                      "${nvidia_x11.out}/bin/nvidia-sleep.sh 'suspend'"
+                    ];
+                  };
                   before = [ "systemd-suspend-then-hibernate.service" ];
                   requiredBy = [ "systemd-suspend-then-hibernate.service" ];
                 };
