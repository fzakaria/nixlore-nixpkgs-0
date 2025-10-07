From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualbox-host: fix for kernels >= 6.12
Date: Tue, 07 Oct 2025 16:12:49 +0000
Message-ID: <449553.patch.56a1f9c4ca43@nixpkgs.nixlore.dev>
In-Reply-To: <449553@nixpkgs.nixlore.dev>
References: <449553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449553/commits/56a1f9c4ca43a3a62a5f372347b1a9a47939ff12
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change in Linux 6.12 broke VirtualBox without an added kernel
parameter. VirtualBox version 7.2.2 has a fix, but it only works
for kernels >= 6.16.

(cherry picked from commit b04d39b01c8c84cb435de125f2fecf8952646bbc)
---
 nixos/modules/virtualisation/virtualbox-host.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index 1ca612269303..c0c64e722bc0 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -164,6 +164,16 @@ in
           "vboxnetflt"
         ];
         boot.extraModulePackages = [ kernelModules ];
+        # See https://github.com/VirtualBox/virtualbox/issues/188
+        boot.kernelParams =
+          lib.mkIf
+            (
+              lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12"
+              && lib.versionOlder config.boot.kernelPackages.kernel.version "6.16"
+            )
+            [
+              "kvm.enable_virt_at_load=0"
+            ];
 
         services.udev.extraRules = ''
           KERNEL=="vboxdrv",    OWNER="root", GROUP="vboxusers", MODE="0660", TAG+="systemd"
