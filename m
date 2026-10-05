From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrcpy: 4.1 -> 5.0.1
Date: Mon, 05 Oct 2026 11:17:22 +0000
Message-ID: <570470.patch.f67939ec0152@nixpkgs.nixlore.dev>
In-Reply-To: <570470@nixpkgs.nixlore.dev>
References: <570470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570470/commits/f67939ec01529806823f4d463efaf1ac72d9aa7a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Genymobile/scrcpy/releases/tag/v5.0.1
Diff: https://github.com/Genymobile/scrcpy/compare/v4.1...v5.0.1
---
 pkgs/by-name/sc/scrcpy/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scrcpy/package.nix b/pkgs/by-name/sc/scrcpy/package.nix
index 697ce7a422ce..e98550198fed 100644
--- a/pkgs/by-name/sc/scrcpy/package.nix
+++ b/pkgs/by-name/sc/scrcpy/package.nix
@@ -11,20 +11,21 @@
 
   android-tools,
   ffmpeg,
+  libdrm,
   libusb1,
   sdl3,
 }:
 
 let
-  version = "4.1";
+  version = "5.0.1";
   prebuilt_server = fetchurl {
     name = "scrcpy-server";
     inherit version;
     url = "https://github.com/Genymobile/scrcpy/releases/download/v${version}/scrcpy-server-v${version}";
-    hash = "sha256-3qy5ke0lCXFRYP/ceQfke0Fg6zDRVmIX6QR/1biFDK4=";
+    hash = "sha256-dk6295gR1SEf6d80ESCIK6mZTHphuJfXvz+2YuU7xTY=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "scrcpy";
   inherit version;
 
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
     owner = "Genymobile";
     repo = "scrcpy";
     tag = "v${version}";
-    hash = "sha256-x7ICNxR1i3WCPmYLsE/kmQ7vkNL9Be1M4m5SJMiXob4=";
+    hash = "sha256-zms3jDqo8CgIyaAglw13dAF0OP7mCP18Z2nIWyq0Thg=";
   };
 
   nativeBuildInputs = [
@@ -45,8 +46,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     ffmpeg
-    sdl3
     libusb1
+    sdl3
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libdrm
   ];
 
   # Manually install the server jar to prevent Meson from "fixing" it
