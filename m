From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.packages.linux_7_1.nvidiaPackages.new_feature.open: fix build
Date: Tue, 11 Aug 2026 12:15:46 +0000
Message-ID: <551471.patch.0f9129da382e@nixpkgs.nixlore.dev>
In-Reply-To: <551471@nixpkgs.nixlore.dev>
References: <551471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551471/commits/0f9129da382ea6a67121233ac29aee839e90a9a5
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index fc8283dd21cb..8cdabebfa108 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -56,6 +56,11 @@ let
     url = "https://github.com/CachyOS/CachyOS-PKGBUILDS/raw/d5629d64ac1f9e298c503e407225b528760ffd37/nvidia/nvidia-utils/kernel-6.19.patch";
     hash = "sha256-YuJjSUXE6jYSuZySYGnWSNG5sfVei7vvxDcHx3K+IN4=";
   };
+
+  of_gpio_const_patch = fetchpatch {
+    url = "https://github.com/NVIDIA/open-gpu-kernel-modules/commit/24e68a854f50e2de5b7ead18bd4d28d22566c005.patch";
+    hash = "sha256-T95DwOaCmEbuOp/5CYqveshrxwhMcantXZ+hRJ7XucA=";
+  };
 in
 rec {
   mkDriver = generic;
@@ -86,6 +91,9 @@ rec {
     openSha256 = "sha256-rQHOOOY4KL92Ww3KDwh+j4eGU7oNAH8LutZC5wmFnPo=";
     settingsSha256 = "sha256-ZEMo8I8Zc2Tq6RVDNYpAH+f094dUaZiBqO+5f6lIjRI=";
     persistencedSha256 = "sha256-aXmD2VY1RLlgAnlHhOUMWzvMyhI6JTClcFLm4imF/mA=";
+    patchesOpen = [
+      of_gpio_const_patch
+    ];
   };
 
   beta = generic {
