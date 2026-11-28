From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] alt-tab-macos: ensure the build respects deployment target
Date: Sat, 28 Nov 2026 04:03:00 +0000
Message-ID: <594445.patch.d0d09b2c7def@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445/commits/d0d09b2c7defabe4699f6f75d46257f8785ac20f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 6bafe4056ecc..af4674e3197a 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -14,7 +14,6 @@
 let
   toPlist = lib.generators.toPlist { escape = true; };
   deploymentTarget = "14.0";
-  sdkVersion = "26.0";
   shortcutRecorderDir = "vendor/ShortcutRecorder/Sources/ShortcutRecorder";
 
   # Framework descriptors drive both the build (compilation) and the install
@@ -88,14 +87,8 @@ let
     "-swift-version"
     "5"
     "-disable-bridging-pch"
-    "-Xlinker"
-    "-platform_version"
-    "-Xlinker"
-    "macos"
-    "-Xlinker"
-    deploymentTarget
-    "-Xlinker"
-    sdkVersion
+    "-target"
+    stdenv.hostPlatform.swift.triple
   ];
 
   # These are the non-localized files in upstream's PBXResourcesBuildPhase.
@@ -333,7 +326,7 @@ stdenv.mkDerivation (finalAttrs: {
       ${lib.concatMapStringsSep " " (fw: "-l${fw}") allFrameworks} \
       -F /System/Library/PrivateFrameworks \
       -framework SkyLight -framework Carbon -framework AppKit -framework Cocoa \
-      -framework ScreenCaptureKit -framework ApplicationServices \
+      -Xlinker -weak_framework -Xlinker ScreenCaptureKit -framework ApplicationServices \
       -framework CoreGraphics -framework CoreText \
       -Xlinker -rpath -Xlinker "@executable_path/../Frameworks" \
       "$buildDir/AppCenterApplication.o" \
