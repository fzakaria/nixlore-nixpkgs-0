From: "Cryolitia PukNgae" <cryolitia@mercallure.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-rpi: warn to drop in the future
Date: Wed, 07 Jan 2026 08:17:59 +0000
Message-ID: <477665.patch.e42880873517@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665/commits/e42880873517f923d7ab65fdc939880547f3a405
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradually deprecate the only vendor kernel exception in nixpkgs and move
it to nixos-hardware

The proposal was made at https://github.com/NixOS/nixpkgs/pull/284391

Signed-off-by: Cryolitia PukNgae <cryolitia@mercallure.com>
---
 pkgs/top-level/linux-kernels.nix | 82 +++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 32 deletions(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 68824bbc5eb8..a254981f65bd 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -92,38 +92,6 @@ in
         # New vendor kernels should go to nixos-hardware instead.
         # e.g. https://github.com/NixOS/nixos-hardware/tree/master/microsoft/surface/kernel
 
-        linux_rpi1 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
-          kernelPatches = with kernelPatches; [
-            bridge_stp_helper
-            request_key_helper
-          ];
-          rpiVersion = 1;
-        };
-
-        linux_rpi2 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
-          kernelPatches = with kernelPatches; [
-            bridge_stp_helper
-            request_key_helper
-          ];
-          rpiVersion = 2;
-        };
-
-        linux_rpi3 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
-          kernelPatches = with kernelPatches; [
-            bridge_stp_helper
-            request_key_helper
-          ];
-          rpiVersion = 3;
-        };
-
-        linux_rpi4 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
-          kernelPatches = with kernelPatches; [
-            bridge_stp_helper
-            request_key_helper
-          ];
-          rpiVersion = 4;
-        };
-
         linux_5_10 = callPackage ../os-specific/linux/kernel/mainline.nix {
           branch = "5.10";
           kernelPatches = [
@@ -300,6 +268,56 @@ in
         linux_rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11";
 
         linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
+
+        # Remove warning added on 2026-04-01
+        linux_rpi1 =
+          lib.warnOnInstantiate
+            "linux-rpi series will be removed in a future release. Please change to use nixos-hardware."
+            (
+              callPackage ../os-specific/linux/kernel/linux-rpi.nix {
+                kernelPatches = with kernelPatches; [
+                  bridge_stp_helper
+                  request_key_helper
+                ];
+                rpiVersion = 1;
+              }
+            );
+        linux_rpi2 =
+          lib.warnOnInstantiate
+            "linux-rpi series will be removed in a future release. Please change to use nixos-hardware."
+            (
+              callPackage ../os-specific/linux/kernel/linux-rpi.nix {
+                kernelPatches = with kernelPatches; [
+                  bridge_stp_helper
+                  request_key_helper
+                ];
+                rpiVersion = 2;
+              }
+            );
+        linux_rpi3 =
+          lib.warnOnInstantiate
+            "linux-rpi series will be removed in a future release. Please change to use nixos-hardware."
+            (
+              callPackage ../os-specific/linux/kernel/linux-rpi.nix {
+                kernelPatches = with kernelPatches; [
+                  bridge_stp_helper
+                  request_key_helper
+                ];
+                rpiVersion = 3;
+              }
+            );
+        linux_rpi4 =
+          lib.warnOnInstantiate
+            "linux-rpi series will be removed in a future release. Please change to use nixos-hardware."
+            (
+              callPackage ../os-specific/linux/kernel/linux-rpi.nix {
+                kernelPatches = with kernelPatches; [
+                  bridge_stp_helper
+                  request_key_helper
+                ];
+                rpiVersion = 4;
+              }
+            );
       }
     )
   );
