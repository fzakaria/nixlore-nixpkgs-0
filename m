From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.dolphin: add glslang as extraBuildInputs
Date: Mon, 08 Jun 2026 09:37:50 +0000
Message-ID: <529454.patch.b8a4325b8bbe@nixpkgs.nixlore.dev>
In-Reply-To: <529454@nixpkgs.nixlore.dev>
References: <529454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529454/commits/b8a4325b8bbe40983854d44e7d03906cc3f07155
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/dolphin.nix      | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index eb3ca8de39b7..9ff08b1ff89f 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -3,19 +3,20 @@
   fetchFromGitHub,
   cmake,
   curl,
+  glslang,
+  libevdev,
   libGL,
   libGLU,
-  libevdev,
-  mkLibretroCore,
-  pkg-config,
-  udev,
+  libx11,
+  libxcb,
   libxcb-util,
-  libxrandr,
+  libxext,
   libxi,
   libxinerama,
-  libxext,
-  libx11,
-  libxcb,
+  libxrandr,
+  mkLibretroCore,
+  pkg-config,
+  udev,
 }:
 mkLibretroCore {
   core = "dolphin";
@@ -36,17 +37,18 @@ mkLibretroCore {
   ];
 
   extraBuildInputs = [
+    glslang
     libGL
     libGLU
     libevdev
-    udev
     libx11
+    libxcb
+    libxcb-util
     libxext
     libxi
     libxinerama
     libxrandr
-    libxcb
-    libxcb-util
+    udev
   ];
 
   makefile = "Makefile";
