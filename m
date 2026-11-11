From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mgba: 0-unstable-2026-07-28 -> 0-unstable-2026-09-16
Date: Wed, 11 Nov 2026 23:03:36 +0000
Message-ID: <586957.patch.f49550c4f0bf@nixpkgs.nixlore.dev>
In-Reply-To: <586957@nixpkgs.nixlore.dev>
References: <586957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586957/commits/f49550c4f0bf0905bd6728c875fea250dc15d9db
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the make-based libretro build (Makefile.libretro)
with CMake in libretro/mgba@89404771c9, so build with CMake using the
same flags as upstream's libretro CI.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/mgba.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mgba.nix b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
index dd4ba6c236de..ba3b3fcf058d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mgba.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
@@ -2,18 +2,26 @@
   lib,
   fetchFromGitHub,
   mkLibretroCore,
+  cmake,
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "0-unstable-2026-07-28";
+  version = "0-unstable-2026-09-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mgba";
-    rev = "32de792178a3662cd0402c8568fccfaad4a764a1";
-    hash = "sha256-Wz2qr657sF7D9R2jkHJLLs1BHkoKxYXd2rUAbroY5Rw=";
+    rev = "7a12d6d4b9acb14c0ae62c9166b6a2f3d08007f6";
+    hash = "sha256-wjoiZnAIG1L6Sox8HLCPLwrAm2c3XJNNoPn3aftUEBw=";
   };
 
+  extraNativeBuildInputs = [ cmake ];
+  cmakeFlags = [
+    (lib.cmakeBool "LIBMGBA_ONLY" true)
+    (lib.cmakeBool "BUILD_LIBRETRO" true)
+  ];
+  makefile = "Makefile";
+
   meta = {
     description = "Port of mGBA to libretro";
     homepage = "https://github.com/libretro/mgba";
