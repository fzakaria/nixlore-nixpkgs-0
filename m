From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipu7-camera-hal: backport patch for unstable build
Date: Mon, 12 Jan 2026 08:39:16 +0000
Message-ID: <479283.patch.01a5efa47470@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283/commits/01a5efa47470cf5800f4e8b352d7bbe24b81e788
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Origin: https://github.com/intel/ipu7-camera-hal/pull/25
---
 ...1-Fix-missing-definition-of-uint32_t.patch | 21 +++++++++++++++++++
 .../libraries/ipu7-camera-hal/default.nix     |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/ipu7-camera-hal/0001-Fix-missing-definition-of-uint32_t.patch

diff --git a/pkgs/development/libraries/ipu7-camera-hal/0001-Fix-missing-definition-of-uint32_t.patch b/pkgs/development/libraries/ipu7-camera-hal/0001-Fix-missing-definition-of-uint32_t.patch
new file mode 100644
index 000000000000..ca0da04ba74e
--- /dev/null
+++ b/pkgs/development/libraries/ipu7-camera-hal/0001-Fix-missing-definition-of-uint32_t.patch
@@ -0,0 +1,21 @@
+From f8ea16f7c4cc29201f39659b664ac40f6d1b0a49 Mon Sep 17 00:00:00 2001
+From: Hao Yao <hao.yao@intel.com>
+Date: Mon, 29 Sep 2025 16:55:12 +0800
+Subject: [PATCH] Fix missing definition of uint32_t
+
+Signed-off-by: Hao Yao <hao.yao@intel.com>
+---
+ src/platformdata/gc/HalStream.h                                 | 2 ++
+ 1 files changed, 2 insertions(+), 0 deletions(-)
+
+diff --git a/src/platformdata/gc/HalStream.h b/src/platformdata/gc/HalStream.h
+index 1ef32a3..799a140 100644
+--- a/src/platformdata/gc/HalStream.h
++++ b/src/platformdata/gc/HalStream.h
+@@ -16,6 +16,8 @@
+ 
+ #pragma once
+ 
++#include <stdint.h>
++
+ namespace icamera {
diff --git a/pkgs/development/libraries/ipu7-camera-hal/default.nix b/pkgs/development/libraries/ipu7-camera-hal/default.nix
index 542dfc7d4fcd..38e6119e7816 100644
--- a/pkgs/development/libraries/ipu7-camera-hal/default.nix
+++ b/pkgs/development/libraries/ipu7-camera-hal/default.nix
@@ -39,6 +39,10 @@ stdenv.mkDerivation {
     hash = "sha256-/bSH+NJgVQ4HoW6yDlZGyg9EqTs+t0S3ZibVwl7IWf4=";
   };
 
+  patches = [
+    ./0001-Fix-missing-definition-of-uint32_t.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
