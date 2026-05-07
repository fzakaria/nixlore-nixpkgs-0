From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualisation.kvmgt: explain explicitly it is meant for host
Date: Thu, 07 May 2026 12:02:07 +0000
Message-ID: <517650.patch.7c9a87f01768@nixpkgs.nixlore.dev>
In-Reply-To: <517650@nixpkgs.nixlore.dev>
References: <517650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517650/commits/7c9a87f0176869d7dbb75f46170dc0943629a944
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #516891.
---
 nixos/modules/virtualisation/kvmgt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
index f74036e35e1a..1c78e16d9256 100644
--- a/nixos/modules/virtualisation/kvmgt.nix
+++ b/nixos/modules/virtualisation/kvmgt.nix
@@ -25,9 +25,9 @@ in
     virtualisation.kvmgt = {
       enable = mkEnableOption ''
         KVMGT (iGVT-g) VGPU support.
-        Allows Qemu/KVM guests to share host's Intel integrated graphics card.
+        When enabled on a host, allows Qemu/KVM guests to share host's Intel integrated graphics card.
         Currently only one graphical device can be shared.
-        To allow users to access the device without root add them to the kvm group: `users.extraUsers.<yourusername>.extraGroups = [ "kvm" ];`
+        To allow host users to access the device without root add them to the kvm group: `users.extraUsers.<yourusername>.extraGroups = [ "kvm" ];`
       '';
       # multi GPU support is under the question
       device = mkOption {
@@ -39,7 +39,7 @@ in
         default = { };
         type = with types; attrsOf (submodule [ { options = vgpuOptions; } ]);
         description = ''
-          Virtual GPUs to be used in Qemu.
+          Virtual GPUs of the host to be used in Qemu.
           You can find devices via {command}`ls /sys/bus/pci/devices/*/mdev_supported_types` and find info about device via {command}`cat /sys/bus/pci/devices/*/mdev_supported_types/i915-GVTg_V5_4/description`
         '';
         example = {
