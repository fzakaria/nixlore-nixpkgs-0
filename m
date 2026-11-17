From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus: add `qemuPackage` option
Date: Tue, 17 Nov 2026 23:16:18 +0000
Message-ID: <589678.patch.eff134a30edc@nixpkgs.nixlore.dev>
In-Reply-To: <589678@nixpkgs.nixlore.dev>
References: <589678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589678/commits/eff134a30edcadf67edf4566a8b86ee5c15c6e0a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let `services.incus` use a QEMU package with fewer dependencies, like:

```nix
qemu_kvm.override {
    pipewireSupport = false;
    sdlSupport = false;
    gtkSupport = false;
}
```

Assisted-by: Claude:claude-fable-5-2
---
 nixos/modules/virtualisation/incus.nix | 35 +++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index e66f6ad87bd2..81d2746c173c 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -24,7 +24,7 @@ let
       (linkFarm "incus-qemu-libexec" [
         {
           name = "bin";
-          path = "${qemu_kvm}/libexec";
+          path = "${cfg.qemuPackage}/libexec";
         }
       ])
 
@@ -57,7 +57,7 @@ let
       lz4
       nftables
       qemu-utils
-      qemu_kvm
+      cfg.qemuPackage
       rsync
       skopeo
       squashfs-tools-ng
@@ -201,6 +201,33 @@ in
         description = "The lxc package to use.";
       };
 
+      qemuPackage = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.qemu_kvm.override {
+          alsaSupport = false;
+          pulseSupport = false;
+          pipewireSupport = false;
+          jackSupport = false;
+          sdlSupport = false;
+          gtkSupport = false;
+          # QEMU is run with `-display egl-headless,gl=on`
+          openGLSupport = true;
+        };
+        defaultText = lib.literalExpression ''
+          pkgs.qemu_kvm.override {
+            alsaSupport = false;
+            pulseSupport = false;
+            pipewireSupport = false;
+            jackSupport = false;
+            sdlSupport = false;
+            gtkSupport = false;
+            openGLSupport = true;
+          }
+        '';
+        example = lib.literalExpression "pkgs.qemu_kvm";
+        description = "The QEMU package that runs the VMs.";
+      };
+
       clientPackage = lib.mkOption {
         type = lib.types.package;
         default = cfg.package.client;
@@ -410,8 +437,8 @@ in
         r /nix/store/*-etc-os-release,
 
         # Support use of VM instance
-        mrix ${pkgs.qemu_kvm}/bin/*,
-        r ${pkgs.qemu_kvm}/share/qemu/**,
+        mrix ${cfg.qemuPackage}/bin/*,
+        r ${cfg.qemuPackage}/share/qemu/**,
         rk ${OVMF2MB.fd}/FV/*.fd,
         rk ${pkgs.OVMFFull.fd}/FV/*.fd,
       ''
