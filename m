From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] rustdesk-flutter: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:49 +0000
Message-ID: <464396.patch.5eb5329efd8f@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/5eb5329efd8fbef300002c1dabf8f907528350e9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 4 ++--
 pkgs/by-name/ru/rustdesk-flutter/pins.nix    | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/pins.nix

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 1544b0e838f0..05459b33fc5c 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -5,7 +5,7 @@
   copyDesktopItems,
   fetchFromGitHub,
   flutter329,
-  ffmpeg_7,
+  ffmpeg,
   gst_all_1,
   fuse3,
   libXtst,
@@ -119,7 +119,7 @@ flutter329.buildFlutterApplication rec {
   ];
 
   buildInputs = [
-    ffmpeg_7
+    ffmpeg
     fuse3
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
diff --git a/pkgs/by-name/ru/rustdesk-flutter/pins.nix b/pkgs/by-name/ru/rustdesk-flutter/pins.nix
new file mode 100644
index 000000000000..87892a11e15e
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter/pins.nix
@@ -0,0 +1,4 @@
+{ ffmpeg_7 }:
+{
+  ffmpeg = ffmpeg_7;
+}
