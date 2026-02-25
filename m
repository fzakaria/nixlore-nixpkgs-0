From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] minimal-bootstrap.linux-headers: drop dependency on musl, fix arch
Date: Wed, 25 Feb 2026 18:19:00 +0000
Message-ID: <494106.patch.18ca578922cd@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/18ca578922cd84cb5a55dd3d3a8fb319ea439dee
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/linux-headers/default.nix        | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
index 7fa036e53b2c..666a6c71ac74 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
@@ -3,7 +3,6 @@
   fetchurl,
   bash,
   gcc,
-  musl,
   binutils,
   gnumake,
   gnused,
@@ -13,6 +12,7 @@
   findutils,
   gnutar,
   xz,
+  hostPlatform,
 }:
 let
   pname = "linux-headers";
@@ -29,7 +29,6 @@ bash.runCommand "${pname}-${version}"
 
     nativeBuildInputs = [
       gcc
-      musl
       binutils
       gnumake
       gnused
@@ -54,7 +53,7 @@ bash.runCommand "${pname}-${version}"
     cd linux-${version}
 
     # Build
-    make -j $NIX_BUILD_CORES CC=musl-gcc HOSTCC=musl-gcc ARCH=x86 headers
+    make -j $NIX_BUILD_CORES HOSTCC=gcc ARCH=${hostPlatform.linuxArch} headers
 
     # Install
     find usr/include -name '.*' -exec rm {} +
