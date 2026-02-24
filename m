From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] linux/common-config: disable nova_core and drm_nova
Date: Tue, 24 Feb 2026 07:30:29 +0000
Message-ID: <493587.patch.4ec7bd6831cd@nixpkgs.nixlore.dev>
In-Reply-To: <493587@nixpkgs.nixlore.dev>
References: <493587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493587/commits/4ec7bd6831cd54afb601ab6281954e4d2566baf8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4469240b411d16aaf23c4c21f02870a81c84fdeb)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3ca1302a5ad8..571b92b5242c 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -563,6 +563,10 @@ let
         # Enable CEC over DisplayPort
         DRM_DP_CEC = whenOlder "6.10" yes;
         DRM_DISPLAY_DP_AUX_CEC = whenAtLeast "6.10" yes;
+
+        # Do not enable Nova drivers, which are still WIP. This is the Kconfig default.
+        NOVA_CORE = whenAtLeast "6.15" no;
+        DRM_NOVA = whenAtLeast "6.16" no;
       }
       //
         lib.optionalAttrs
