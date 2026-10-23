From: "Tom Franklin" <github@thomasfranklin.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: add support for wayland keyboard inhibit
Date: Fri, 23 Oct 2026 15:15:07 +0000
Message-ID: <577915.patch.b34e4416acfa@nixpkgs.nixlore.dev>
In-Reply-To: <577915@nixpkgs.nixlore.dev>
References: <577915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577915/commits/b34e4416acfa32ae3084aa5c353d5f4a88057485
X-GitHub-Login: thomasjcf21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 4b72996302c1..1a4c8be11028 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -32,6 +32,9 @@
   addDriverRunpath,
   perl,
   openssl,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
 }:
 let
   flutterRustBridge = rustPlatform.buildRustPackage rec {
@@ -141,6 +144,11 @@ flutter329.buildFlutterApplication rec {
     pam
     xdotool
     openssl
+    # Needed for Wayland keyboard-shortcuts-inhibit (flutter/linux/CMakeLists.txt).
+    # CMake locates wayland-scanner via pkg-config and runs it by absolute path.
+    wayland
+    wayland-protocols
+    wayland-scanner
   ];
 
   prePatch = ''
