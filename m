From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-slim_26: fix gcc16 build on aarch64-linux
Date: Mon, 05 Oct 2026 08:29:27 +0000
Message-ID: <570428.patch.9907adc0d10c@nixpkgs.nixlore.dev>
In-Reply-To: <570428@nixpkgs.nixlore.dev>
References: <570428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570428/commits/9907adc0d10cd2636b9dbe9e96bea31689764469
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled from https://chromium-review.googlesource.com/c/v8/v8/+/8500805.

Fixes: #568974
---
 .../web/nodejs/memcpy-climits.patch           | 22 +++++++++++++++++++
 pkgs/development/web/nodejs/v26.nix           |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/web/nodejs/memcpy-climits.patch

diff --git a/pkgs/development/web/nodejs/memcpy-climits.patch b/pkgs/development/web/nodejs/memcpy-climits.patch
new file mode 100644
index 000000000000..7b056d5cb680
--- /dev/null
+++ b/pkgs/development/web/nodejs/memcpy-climits.patch
@@ -0,0 +1,22 @@
+From 3efa9faedf576b3e72441f0e021c183b4ae855ca Mon Sep 17 00:00:00 2001
+From: Antoine du Hamel <duhamelantoine1995@gmail.com>
+Date: Sun, 04 Oct 2026 23:20:27 +0200
+Subject: [PATCH] fix compilation with GCC 16 on arm64
+
+Change-Id: I2cbe5f2a68d4a69bac48eea876ff0ed0cb589171
+Bug: https://github.com/nodejs/node/pull/66497#issuecomment-5978321562
+Reviewed-on: https://chromium-review.googlesource.com/c/v8/v8/+/8500805
+---
+
+diff --git a/deps/v8/src/base/memcopy.h b/deps/v8/src/base/memcopy.h
+index 4c2bea2..51b285d 100644
+--- a/deps/v8/src/base/memcopy.h
++++ b/deps/v8/src/base/memcopy.h
+@@ -5,6 +5,7 @@
+ #ifndef V8_BASE_MEMCOPY_H_
+ #define V8_BASE_MEMCOPY_H_
+ 
++#include <limits.h>
+ #include <stdlib.h>
+ 
+ #include <algorithm>
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 7035607ca7fc..ddd5fdf90c45 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -49,6 +49,9 @@ buildNodejs {
       ./use-nix-codesign.patch
 
       ./fix-temporal-integration-with-shared-icu.patch
+
+      # https://github.com/NixOS/nixpkgs/issues/568974
+      ./memcpy-climits.patch
     ]
     ++ gypPatches;
 }
