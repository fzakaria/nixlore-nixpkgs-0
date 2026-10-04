From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armv7: enable mediatek and clocks for bpi-r2
Date: Sun, 04 Oct 2026 09:58:42 +0000
Message-ID: <570109.patch.fae929af288e@nixpkgs.nixlore.dev>
In-Reply-To: <570109@nixpkgs.nixlore.dev>
References: <570109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570109/commits/fae929af288e474e50e6d221754a2b3fe1939790
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 53008b3434e7..9e0bc547cc09 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -414,10 +414,13 @@ let
 
       # Gate for the DINGHAI_PF module
       DINGHAI = whenAtLeast "7.3" yes;
+
+      NET_VENDOR_MEDIATEK = yes;
+      # MT7623 (BPI-R2):  eth/USB3/PCIe clocks live in ethsys/hifsys
+      COMMON_CLK_MT2701_ETHSYS = option yes;
+      COMMON_CLK_MT2701_HIFSYS = option yes;
     }
     // lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
-      # Not enabled by default, hides modules behind it
-      NET_VENDOR_MEDIATEK = yes;
       # Enable SoC interface for MT7915 module, required for MT798X.
       MT7986_WMAC = whenBetween "5.18" "6.6" yes;
       MT798X_WMAC = whenAtLeast "6.6" yes;
