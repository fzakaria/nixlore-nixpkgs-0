From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] v4l2-relayd: 0.1.3 -> 0.1.5
Date: Sat, 30 Aug 2025 15:34:08 +0000
Message-ID: <438647.patch.d008e25470d7@nixpkgs.nixlore.dev>
In-Reply-To: <438647@nixpkgs.nixlore.dev>
References: <438647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438647/commits/d008e25470d76a69e5cd32b9089349ae3aff2a53
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l2-relayd/package.nix          | 13 +++++++------
 .../upstream-v4l2loopback-compatibility.patch    | 16 ----------------
 2 files changed, 7 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/v4/v4l2-relayd/upstream-v4l2loopback-compatibility.patch

diff --git a/pkgs/by-name/v4/v4l2-relayd/package.nix b/pkgs/by-name/v4/v4l2-relayd/package.nix
index 8d056f3a00e2..b4b47eb35a16 100644
--- a/pkgs/by-name/v4/v4l2-relayd/package.nix
+++ b/pkgs/by-name/v4/v4l2-relayd/package.nix
@@ -8,21 +8,18 @@
   libtool,
   pkg-config,
   which,
+  gitUpdater,
 }:
 stdenv.mkDerivation rec {
   pname = "v4l2-relayd";
-  version = "0.1.3";
+  version = "0.1.5";
 
   src = fetchgit {
     url = "https://git.launchpad.net/v4l2-relayd";
     tag = "upstream/${version}";
-    hash = "sha256-oU6naDFZ0PQVHZ3brANfMULDqYMYxeJN+MCUCvN/DpU=";
+    hash = "sha256-D+OWkny+TYNJt08X+nl7EYs5tp51vjvig/vuID6lkmg=";
   };
 
-  patches = [
-    ./upstream-v4l2loopback-compatibility.patch
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     libtool
@@ -38,6 +35,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh --prefix=$out";
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "upstream/";
+  };
+
   meta = with lib; {
     description = "Streaming relay for v4l2loopback using GStreamer";
     mainProgram = "v4l2-relayd";
diff --git a/pkgs/by-name/v4/v4l2-relayd/upstream-v4l2loopback-compatibility.patch b/pkgs/by-name/v4/v4l2-relayd/upstream-v4l2loopback-compatibility.patch
deleted file mode 100644
index 643535228256..000000000000
--- a/pkgs/by-name/v4/v4l2-relayd/upstream-v4l2loopback-compatibility.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/v4l2-relayd.c b/src/v4l2-relayd.c
-index 21bb0d5..cfc9e27 100644
---- a/src/v4l2-relayd.c
-+++ b/src/v4l2-relayd.c
-@@ -27,7 +27,10 @@
- #include <gst/app/gstappsrc.h>
- #include <gst/video/video-info.h>
- 
--#define V4L2_EVENT_PRI_CLIENT_USAGE  V4L2_EVENT_PRIVATE_START
-+#define V4L2LOOPBACK_EVENT_BASE (V4L2_EVENT_PRIVATE_START)
-+#define V4L2LOOPBACK_EVENT_OFFSET 0x08E00000
-+#define V4L2_EVENT_PRI_CLIENT_USAGE \
-+	(V4L2LOOPBACK_EVENT_BASE + V4L2LOOPBACK_EVENT_OFFSET + 1)
- 
- struct v4l2_event_client_usage {
-   __u32 count;
