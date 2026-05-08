From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zswap: Add dynamicSwap option
Date: Fri, 08 May 2026 04:44:40 +0000
Message-ID: <517915.patch.1113d0cb1d4c@nixpkgs.nixlore.dev>
In-Reply-To: <517915@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915/commits/1113d0cb1d4c076f416f5ba7df60289d366290df
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/zswap.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
index d5312c37a03d..f628fa20897d 100644
--- a/nixos/modules/system/boot/zswap.nix
+++ b/nixos/modules/system/boot/zswap.nix
@@ -115,6 +115,22 @@ in
         on systems with limited memory.
       '';
     };
+
+    dynamicSwap = mkOption {
+      type = types.bool;
+      default = config.services.swapspace.enable;
+      defaultText = literalExpression "config.services.swapspace.enable";
+      visible = false;
+      description = ''
+        Zswap requires a swap device to work properly. By default, the zswap
+        module checks for an entry in 'swapDevices' to ensure this condition
+        is met. However, some setups add swap devices dynamically, such as with
+        GPT partition auto discovery or 'services.swapspace'.
+
+        Set this value to true to assert that a swap device will be added
+        dynamically, and bypass the check for a 'swapDevices' entry.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -161,7 +177,7 @@ in
         '';
       }
       {
-        assertion = config.swapDevices != [ ];
+        assertion = config.swapDevices != [ ] || cfg.dynamicSwap;
         message = ''
           Zswap requires at least one physical swap device to function as a backing store.
 
@@ -171,6 +187,9 @@ in
             device = "/var/lib/swapfile";
             size = 16 * 1024; # 16GB
           } ];
+
+          If swap devices will be added dynamically (eg. by GPT partition auto discovery),
+          set 'boot.zswap.dynamicSwap = true' to bypass this check.
         '';
       }
       {
