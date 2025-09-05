From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/nvidia: symlink sleep dropin
Date: Fri, 05 Sep 2025 13:29:50 +0000
Message-ID: <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422/commits/653bb068a136a010e49687f69fd0ca6c4293b0f2
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index b6ec8474e12e..274062de9210 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -719,6 +719,18 @@ in
             cfg.powerManagement.enable && !cfg.powerManagement.kernelSuspendNotifier
           ) nvidia_x11.out;
 
+          environment.etc."systemd/system-sleep/nvidia".source = lib.mkIf cfg.powerManagement.enable (
+            pkgs.writeShellScript "nvidia-sleep" ''
+              export PATH=${
+                lib.makeBinPath [
+                  pkgs.coreutils
+                  pkgs.kbd
+                ]
+              }:$PATH
+              exec "${nvidia_x11.out}/lib/systemd/system-sleep/nvidia" "$@"
+            ''
+          );
+
           systemd.services =
             let
               nvidiaService = state: {
