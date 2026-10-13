From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: hand off to the shutdown ramfs
Date: Tue, 13 Oct 2026 03:11:09 +0000
Message-ID: <573463.patch.272f87bb0ebf@nixpkgs.nixlore.dev>
In-Reply-To: <573463@nixpkgs.nixlore.dev>
References: <573463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573463/commits/272f87bb0ebffb695f61f0066e0eda53a34ac274
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the native root handoff in stage 2 after preparing the shutdown ramfs and before the final action. Copy the framebuffer holder into that ramfs so its surviving process does not pin the old store.

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/modules/system/boot/plymouth.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index f4923c55e149..5967efa0f50b 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -218,6 +218,24 @@ in
     systemd.services.plymouth-quit.wantedBy = [ "multi-user.target" ];
     systemd.services.plymouth-poweroff.wantedBy = [ "poweroff.target" ];
     systemd.services.plymouth-reboot.wantedBy = [ "reboot.target" ];
+    systemd.shutdownRamfs.storePaths = [
+      "${cfg.package}/libexec/plymouth/plymouthd-fd-escrow"
+    ];
+    systemd.services.plymouth-switch-root-initramfs = mkIf config.systemd.shutdownRamfs.enable {
+      wantedBy = [
+        "halt.target"
+        "kexec.target"
+        "poweroff.target"
+        "reboot.target"
+      ];
+      after = [ "generate-shutdown-ramfs.service" ];
+      before = [
+        "systemd-halt.service"
+        "systemd-kexec.service"
+        "systemd-poweroff.service"
+        "systemd-reboot.service"
+      ];
+    };
     systemd.services.plymouth-read-write.wantedBy = [ "sysinit.target" ];
     systemd.services.systemd-ask-password-plymouth.wantedBy = [ "sysinit.target" ];
     systemd.paths.systemd-ask-password-plymouth.wantedBy = [ "sysinit.target" ];
@@ -309,13 +327,6 @@ in
           "initrd-switch-root.target"
           "sysinit.target"
         ];
-        plymouth-switch-root-initramfs.wantedBy = [
-          "halt.target"
-          "kexec.target"
-          "plymouth-switch-root-initramfs.service"
-          "poweroff.target"
-          "reboot.target"
-        ];
         plymouth-switch-root.wantedBy = [ "initrd-switch-root.target" ];
       };
       # Link in runtime files before starting
