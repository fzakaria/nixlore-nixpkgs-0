From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/43] linux/common-config: explicitly select RUST_FW_LOADER_ABSTRACTIONS for now
Date: Thu, 18 Dec 2025 15:19:07 +0000
Message-ID: <472073.patch.6b6c8b140268@nixpkgs.nixlore.dev>
In-Reply-To: <472073@nixpkgs.nixlore.dev>
References: <472073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472073/commits/6b6c8b140268f092e1fbc66fe7b6d122009ac3cb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 1687e8ee8226..28e640404ba1 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -561,6 +561,10 @@ let
         # Enable CEC over DisplayPort
         DRM_DP_CEC = whenOlder "6.10" yes;
         DRM_DISPLAY_DP_AUX_CEC = whenAtLeast "6.10" yes;
+
+        # Required for Nova
+        # FIXME: remove after https://gitlab.freedesktop.org/drm/rust/kernel/-/commit/3d3352e73a55a4ccf110f8b3419bbe2fbfd8a030 lands
+        RUST_FW_LOADER_ABSTRACTIONS = whenAtLeast "6.12" yes;
       }
       //
         lib.optionalAttrs
