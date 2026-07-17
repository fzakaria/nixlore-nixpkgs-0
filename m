From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] nixos/tests: use dummy X driver in nspawn
Date: Fri, 17 Jul 2026 22:48:40 +0000
Message-ID: <543078.patch.bec7a9e57a7e@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/bec7a9e57a7e018af56d92ea6f7a4363c090ce07
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nspawn containers do not get a private DRM or framebuffer device for an
X server. Select the dummy video driver and a fixed resolution so
graphical tests can run a headless X server.

VKMS would require privileged host setup: its DRM device is created by a
host kernel module and would have to be configured outside and passed
through the test sandbox. ReFrame does not avoid this requirement: it
consumes an existing DRM/KMS device. If VKMS setup and passthrough
become viable, ReFrame could expose that framebuffer over VNC.

https://docs.kernel.org/gpu/vkms.html
https://github.com/AlynxZhou/reframe

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/tests/common/x11.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index 16bdbfa7ae24..99908a12f25a 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -1,19 +1,38 @@
-{ lib, ... }:
+{ config, lib, ... }:
 
+let
+  isNspawn = config.boot.isNspawnContainer;
+in
 {
   imports = [
     ./auto.nix
   ];
 
-  services.xserver.enable = true;
+  services.xserver = lib.mkMerge [
+    {
+      enable = true;
+
+      # Use IceWM as the window manager.
+      windowManager.icewm.enable = true;
+    }
+    (lib.mkIf isNspawn {
+      # nspawn containers have no physical display device, so use a headless
+      # X server for graphical tests.
+      videoDrivers = [ "dummy" ];
+      resolutions = [
+        {
+          x = 1024;
+          y = 768;
+        }
+      ];
+    })
+  ];
 
   # Automatically log in.
   test-support.displayManager.auto.enable = true;
 
-  # Use IceWM as the window manager.
   # Don't use a desktop manager.
   services.displayManager.defaultSession = lib.mkDefault "none+icewm";
-  services.xserver.windowManager.icewm.enable = true;
 
   environment.etc = {
     # Help with OCR
