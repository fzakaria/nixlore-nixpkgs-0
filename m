From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] pipewire: 1.6.11 -> 1.6.12
Date: Fri, 04 Dec 2026 11:45:24 +0000
Message-ID: <597473.patch.c86539e6af7e@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/c86539e6af7e579a1aee6c9dd562ae005f4573e0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114524.EvD37a1CGvjNOZkNcSgKp62okBsDLF--zIoesNh94yo@z>

(cherry picked from commit c6cab38cc4a01cde1288d7038d25882011b8a57d)
---
 .../pi/pipewire/libcamera-0.8-compat.patch      | 17 -----------------
 pkgs/by-name/pi/pipewire/package.nix            |  7 ++-----
 2 files changed, 2 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch

diff --git a/pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch b/pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch
deleted file mode 100644
index d51e7290e6d7..000000000000
--- a/pkgs/by-name/pi/pipewire/libcamera-0.8-compat.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/spa/plugins/libcamera/libcamera-device.cpp	1970-01-01 01:00:01.000000000 +0100
-+++ b/spa/plugins/libcamera/libcamera-device.cpp	2026-11-13 22:48:11.272984696 +0100
-@@ -69,11 +69,11 @@
- {
- 	if (auto location = camera.properties().get(properties::Location)) {
- 		switch (location.value()) {
--		case properties::CameraLocationFront:
-+		case properties::LocationFront:
- 			return "front";
--		case properties::CameraLocationBack:
-+		case properties::LocationBack:
- 			return "back";
--		case properties::CameraLocationExternal:
-+		case properties::LocationExternal:
- 			return "external";
- 		}
- 	}
diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index 054e5d5c4b76..c1d47bbecb03 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -88,7 +88,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
-  version = "1.6.11";
+  version = "1.6.12";
 
   outputs = [
     "out"
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "pipewire";
     tag = finalAttrs.version;
-    hash = "sha256-QNEU3nPvn//TOoN984TlH6zT59HYTS4UDyzZW9/SgCQ=";
+    hash = "sha256-Gi0YsGnvyI0RFDDdDZ06An8os9a8uOQ4BWsqCQCfQGw=";
   };
 
   patches = [
@@ -118,9 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/49ce385c44f4c2882ef0aeac0312e6ae9bc85f8a.patch";
       hash = "sha256-u8DLe6smodalVn3GwhI9RaDZTw4qZs8+Ylg9lxunMF0=";
     })
-
-    # fix references to symbols renamed in libcamera 0.8
-    ./libcamera-0.8-compat.patch
   ];
 
   strictDeps = true;
