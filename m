From: "Soveu" <marx.tomasz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.initrd.availableKernelModules: add "xhci-pci-prom21" from version 7.2
Date: Fri, 10 Jul 2026 17:37:31 +0000
Message-ID: <540456.patch.217f6cba0a54@nixpkgs.nixlore.dev>
In-Reply-To: <540456@nixpkgs.nixlore.dev>
References: <540456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540456/commits/217f6cba0a5493b98f00488440a47b87157faafb
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module introduced in 7.2-rc1. Without it, using any kind of USB keyboard in
plymouth is not possible. See https://bugzilla.kernel.org/show_bug.cgi?id=221721
for more information.
---
 nixos/modules/system/boot/kernel.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 6a9ec9571391..d00f418d756d 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -372,6 +372,9 @@ in
           "atkbd"
           "i8042"
         ]
+        ++ optionals (versionAtLeast config.boot.kernelPackages.kernel.version "7.2") [
+          "xhci-pci-prom21" # https://bugzilla.kernel.org/show_bug.cgi?id=221721
+        ]
       );
 
       boot.initrd.kernelModules = optionals config.boot.initrd.includeDefaultModules [
