From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_6_19.virtualbox: fix build
Date: Sun, 08 Mar 2026 19:15:29 +0000
Message-ID: <497995.patch.072b3af762b1@nixpkgs.nixlore.dev>
In-Reply-To: <497995@nixpkgs.nixlore.dev>
References: <497995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497995/commits/072b3af762b1dd2292d38fc245e06c1c01780c90
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/virtualbox/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
index f6846eb1945d..e0aad9f50a66 100644
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ b/pkgs/os-specific/linux/virtualbox/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   virtualbox,
   kernel,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation {
@@ -14,6 +15,17 @@ stdenv.mkDerivation {
     "stackprotector"
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/rpmfusion/VirtualBox-kmod/ec4795b376212b9361c2554c249886c62008c3f8/kernel-6.19.patch";
+      sha256 = "sha256-HhJ/2dnJQIXGv86Avlb42+gRzAgNx3eq81gfDwmqjeU=";
+      excludes = [
+        "vboxsf/**/*"
+        "vboxguest/**/*"
+      ];
+    })
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   KERN_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
