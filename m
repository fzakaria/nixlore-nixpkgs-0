From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] pipewire: fix build with libcamera 0.8
Date: Mon, 16 Nov 2026 08:23:48 +0000
Message-ID: <588926.patch.24c3abe036cf@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/24c3abe036cff89ee76b942decac760209a95d75
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3103

Unfortunately upstream messed up their patch a little bit by never including
libcamera/version.h or libcamera/libcamera.h so the version definitions are
missing by default. Therefore the simplest option is to simply vendor the
patch removing the preprocessor condition.
---
 .../pi/pipewire/libcamera-0.8-compat.patch      | 17 +++++++++++++++++
 pkgs/by-name/pi/pipewire/package.nix            |  3 +++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch

diff --git a/pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch b/pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch
new file mode 100644
index 000000000000..d51e7290e6d7
--- /dev/null
+++ b/pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch
@@ -0,0 +1,17 @@
+--- a/spa/plugins/libcamera/libcamera-device.cpp	1970-01-01 01:00:01.000000000 +0100
++++ b/spa/plugins/libcamera/libcamera-device.cpp	2026-11-13 22:48:11.272984696 +0100
+@@ -69,11 +69,11 @@
+ {
+ 	if (auto location = camera.properties().get(properties::Location)) {
+ 		switch (location.value()) {
+-		case properties::CameraLocationFront:
++		case properties::LocationFront:
+ 			return "front";
+-		case properties::CameraLocationBack:
++		case properties::LocationBack:
+ 			return "back";
+-		case properties::CameraLocationExternal:
++		case properties::LocationExternal:
+ 			return "external";
+ 		}
+ 	}
diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index 1e6a30c41eec..054e5d5c4b76 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -118,6 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/49ce385c44f4c2882ef0aeac0312e6ae9bc85f8a.patch";
       hash = "sha256-u8DLe6smodalVn3GwhI9RaDZTw4qZs8+Ylg9lxunMF0=";
     })
+
+    # fix references to symbols renamed in libcamera 0.8
+    ./libcamera-0.8-compat.patch
   ];
 
   strictDeps = true;
