From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_nanoboyadvance:_1.8.3_=E2=86=92_1.8.3-unstable-2026?= =?utf-8?q?-05-17?=
Date: Wed, 01 Jul 2026 15:46:05 +0000
Message-ID: <537471.patch.18b5645e42e0@nixpkgs.nixlore.dev>
In-Reply-To: <537471@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471/commits/18b5645e42e0b8dfb363a9f07c0c1d13705a6c84
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoboyadvance/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index 7b6c842f895a..b2634f643f44 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -5,21 +5,31 @@
   cmake,
   python3Packages,
   qt6,
-  SDL2,
+  sdl3,
   fmt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanoboyadvance";
-  version = "1.8.3";
+  version = "1.8.3-unstable-2026-05-17";
 
   src = fetchFromCodeberg {
     owner = "nba-emu";
     repo = "NanoBoyAdvance";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-G/STYu8vOTqoGAGfpPelYV/m0Cth4xMMD1QJ6TbqAF4=";
+    # There are fixes for Wayland (as well as SDL3) after the last release
+    # that need to be included to get something that runs on Wayland
+    #rev = "v${finalAttrs.version}";
+    rev = "e09c3c1a753c6f85c86568a0b88ba79e230b6a07";
+    hash = "sha256-ud/Fau0VKKpTi6PEji/7hdhL1kbI6BD5KUdqzLqDkfU=";
   };
 
+  # As the environment variable can be overridden, until the Wayland + EGL
+  # issue is resolved "xcb" must be forced over "wayland". Upstream notes that
+  # this affects other emulators + Steam too.
+  qtWrapperArgs = lib.optional stdenv.hostPlatform.isLinux [
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
   nativeBuildInputs = [
     cmake
     python3Packages.jinja2
@@ -28,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qt6.qtbase
-    SDL2
+    sdl3
     fmt
     # NOTE: using these vendored libraries while they contain minor patches
     # libunarr
