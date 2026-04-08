From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webrtc-noise-gain: fix build
Date: Wed, 08 Apr 2026 02:59:31 +0000
Message-ID: <507781.patch.0fcfe80b0baf@nixpkgs.nixlore.dev>
In-Reply-To: <507781@nixpkgs.nixlore.dev>
References: <507781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507781/commits/0fcfe80b0baf26911192f9c00bcd349da2b4a171
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

task_queue_base.h was missing a cstdint.h include.
---
 .../0001-fix-missing-cstdint-include.patch    | 24 +++++++++++++++++++
 .../webrtc-noise-gain/default.nix             |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/webrtc-noise-gain/0001-fix-missing-cstdint-include.patch

diff --git a/pkgs/development/python-modules/webrtc-noise-gain/0001-fix-missing-cstdint-include.patch b/pkgs/development/python-modules/webrtc-noise-gain/0001-fix-missing-cstdint-include.patch
new file mode 100644
index 000000000000..7417ae253e6f
--- /dev/null
+++ b/pkgs/development/python-modules/webrtc-noise-gain/0001-fix-missing-cstdint-include.patch
@@ -0,0 +1,24 @@
+From 54b34a4a58d305ad9f40aceaf333486bc4e59706 Mon Sep 17 00:00:00 2001
+From: Alex Martens <alex@thinglab.org>
+Date: Tue, 7 Apr 2026 19:56:25 -0700
+Subject: [PATCH] Fix missing cstdint include in task_queue_base.h
+
+---
+ .../webrtc-audio-processing-1/api/task_queue/task_queue_base.h   | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/webrtc-audio-processing/webrtc-audio-processing-1/api/task_queue/task_queue_base.h b/webrtc-audio-processing/webrtc-audio-processing-1/api/task_queue/task_queue_base.h
+index 90b1efd..7403ee9 100644
+--- a/webrtc-audio-processing/webrtc-audio-processing-1/api/task_queue/task_queue_base.h
++++ b/webrtc-audio-processing/webrtc-audio-processing-1/api/task_queue/task_queue_base.h
+@@ -11,6 +11,7 @@
+ #define API_TASK_QUEUE_TASK_QUEUE_BASE_H_
+ 
+ #include <memory>
++#include <cstdint>
+ 
+ #include "api/task_queue/queued_task.h"
+ #include "rtc_base/system/rtc_export.h"
+-- 
+2.53.0
+
diff --git a/pkgs/development/python-modules/webrtc-noise-gain/default.nix b/pkgs/development/python-modules/webrtc-noise-gain/default.nix
index 2e6cb401617d..1e670751958b 100644
--- a/pkgs/development/python-modules/webrtc-noise-gain/default.nix
+++ b/pkgs/development/python-modules/webrtc-noise-gain/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage rec {
     hash = "sha256-GbdG2XM11zgPk2VZ0mu7qMv256jaMyJDHdBCBUnynMY=";
   };
 
+  patches = [
+    ./0001-fix-missing-cstdint-include.patch
+  ];
+
   postPatch = with stdenv.hostPlatform.uname; ''
     # Configure the correct host platform for cross builds
     substituteInPlace setup.py --replace-fail \
