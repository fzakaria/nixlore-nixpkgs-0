From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cpu/amd: allow overriding microcode pkg
Date: Sun, 17 Aug 2025 12:39:14 +0000
Message-ID: <434472.patch.9c1653291f65@nixpkgs.nixlore.dev>
In-Reply-To: <434472@nixpkgs.nixlore.dev>
References: <434472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434472/commits/9c1653291f658fe5cad2622a1fa594ba02f72b93
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/cpu/amd-microcode.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/cpu/amd-microcode.nix b/nixos/modules/hardware/cpu/amd-microcode.nix
index 1b95373b0b44..1287b424c4bb 100644
--- a/nixos/modules/hardware/cpu/amd-microcode.nix
+++ b/nixos/modules/hardware/cpu/amd-microcode.nix
@@ -4,6 +4,10 @@
   pkgs,
   ...
 }:
+
+let
+  cfg = config.hardware.cpu.amd;
+in
 {
   ###### interface
   options = {
@@ -16,12 +20,13 @@
       '';
     };
 
+    hardware.cpu.amd.microcodePackage = lib.mkPackageOption pkgs "microcode-amd" { };
   };
 
   ###### implementation
   config = lib.mkIf config.hardware.cpu.amd.updateMicrocode {
     # Microcode updates must be the first item prepended in the initrd
-    boot.initrd.prepend = lib.mkOrder 1 [ "${pkgs.microcode-amd}/amd-ucode.img" ];
+    boot.initrd.prepend = lib.mkOrder 1 [ "${cfg.microcodePackage}/amd-ucode.img" ];
   };
 
 }
