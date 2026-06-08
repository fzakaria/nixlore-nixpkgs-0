From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.dolphin: removed unnecessary dependencies
Date: Mon, 08 Jun 2026 09:37:49 +0000
Message-ID: <529454.patch.0b842d528e34@nixpkgs.nixlore.dev>
In-Reply-To: <529454@nixpkgs.nixlore.dev>
References: <529454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529454/commits/0b842d528e34ebc265b05bda423dd2ddfb752725
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including pcre, part of #356387.
---
 .../emulators/libretro/cores/dolphin.nix          | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index cd32ce5399ef..eb3ca8de39b7 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -3,25 +3,18 @@
   fetchFromGitHub,
   cmake,
   curl,
-  gettext,
-  hidapi,
   libGL,
   libGLU,
   libevdev,
   mkLibretroCore,
-  pcre,
   pkg-config,
-  sfml,
   udev,
   libxcb-util,
-  libxxf86vm,
   libxrandr,
   libxi,
   libxinerama,
   libxext,
   libx11,
-  libsm,
-  libpthread-stubs,
   libxcb,
 }:
 mkLibretroCore {
@@ -41,23 +34,17 @@ mkLibretroCore {
     curl
     pkg-config
   ];
+
   extraBuildInputs = [
-    gettext
-    hidapi
     libGL
     libGLU
     libevdev
-    pcre
-    sfml
     udev
-    libsm
     libx11
     libxext
     libxi
     libxinerama
     libxrandr
-    libxxf86vm
-    libpthread-stubs
     libxcb
     libxcb-util
   ];
