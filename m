From: "Ben Pye" <ben@curlybracket.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable DSI output for RK3588 SoCs
Date: Sat, 07 Feb 2026 07:35:57 +0000
Message-ID: <487872.patch.1688efe84ad6@nixpkgs.nixlore.dev>
In-Reply-To: <487872@nixpkgs.nixlore.dev>
References: <487872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487872/commits/1688efe84ad6d725b1620403a4ac069155c4a73f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68f6eca98b645f4285e6ad6f8fee586a0aef2192)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 571b92b5242c..038e4fe2d4bd 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -589,6 +589,8 @@ let
         DRM_VC4_HDMI_CEC = yes;
         # Enable HDMI out on platforms using the RK3588 lineup of SoCs.
         ROCKCHIP_DW_HDMI_QP = whenAtLeast "6.13" yes;
+        # Enable DSI out on platforms using the RK3588 lineup of SoCs.
+        ROCKCHIP_DW_MIPI_DSI2 = whenAtLeast "6.16" yes;
       };
 
     # Enable Rust and features that depend on it
