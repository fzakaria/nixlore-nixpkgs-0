From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] minimal-bootstrap.linux-headers: build for the correct host platform
Date: Sat, 28 Nov 2026 08:30:07 +0000
Message-ID: <594495.patch.6edeb250e607@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/6edeb250e6071d6ed09ce8e549ad7bd65221c18e
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the correct ARCH for building linux-headers, rather than hardcoding
32-bit x86. Use build platform gcc; that's the only gcc we use. It also
doesn't need to be specifically the musl-wrapped gcc, and it couldn't be
the musl-wrapped gcc for platforms that musl doesn't support.

Use GCC 10. Later, we will want to use musl-headers as a dependency for
gcc-latest, and musl-headers depends on linux-headers.

This build doesn't use make use of the hostPlatform-targeting CC, so
drop that variable.
---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix     | 2 +-
 .../linux/minimal-bootstrap/linux-headers/default.nix    | 9 ++++-----
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index c9011ffb225f..acc6d488d583 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -343,7 +343,7 @@ lib.makeScope
         };
 
         linux-headers = callPackage ./linux-headers {
-          gcc = gcc-latest;
+          gcc-buildbuild = gcc10;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
index 7fa036e53b2c..ee09eee08e84 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
@@ -2,8 +2,8 @@
   lib,
   fetchurl,
   bash,
-  gcc,
-  musl,
+  hostPlatform,
+  gcc-buildbuild,
   binutils,
   gnumake,
   gnused,
@@ -28,8 +28,7 @@ bash.runCommand "${pname}-${version}"
     inherit pname version;
 
     nativeBuildInputs = [
-      gcc
-      musl
+      gcc-buildbuild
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
