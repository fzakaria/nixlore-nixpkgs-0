From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/virtualbox: deprecate virtualbox video driver for kernel 7.0+
Date: Tue, 21 Apr 2026 17:46:37 +0000
Message-ID: <512148.patch.68b0d2b6c530@nixpkgs.nixlore.dev>
In-Reply-To: <512148@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148/commits/68b0d2b6c530e2bb04a5fbf530ff925e0cb72de8
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/virtualbox.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/virtualbox.nix b/nixos/modules/hardware/video/virtualbox.nix
index e7e557e9c327..614613d82d80 100644
--- a/nixos/modules/hardware/video/virtualbox.nix
+++ b/nixos/modules/hardware/video/virtualbox.nix
@@ -4,7 +4,18 @@ let
   inherit (config.services.xserver) videoDrivers;
 in
 {
-  boot.extraModulePackages = lib.mkIf (lib.elem "virtualbox" videoDrivers) [
-    kernelPackages.virtualboxGuestAdditions
-  ];
+  config = lib.mkIf (lib.elem "virtualbox" videoDrivers) {
+    assertions = [
+      {
+        assertion = lib.versionOlder kernelPackages.kernel.version "7.0";
+        message = ''
+          The `virtualbox` video driver provided by VirtualBox Guest Additions has been deprecated upstream for Linux kernel 7.0+.
+        '';
+      }
+    ];
+
+    boot.extraModulePackages = [
+      kernelPackages.virtualboxGuestAdditions
+    ];
+  };
 }
