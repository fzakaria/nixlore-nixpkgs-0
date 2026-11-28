From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] minimal-bootstrap.gcc*: drop rpath flags
Date: Sat, 28 Nov 2026 08:30:05 +0000
Message-ID: <594495.patch.3838b036a887@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/3838b036a887404036ecf769eeefe52f66bd41bc
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I originally thought we would have to set rpath manually here, it
turns out that if binutils is native, this works even without.
For cross-compiling gcc/ng.nix, this is best fixed by setting sysroot
while building binutils.
---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix | 2 --
 pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix  | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 1a980eb9d722..c9011ffb225f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -176,7 +176,6 @@ lib.makeScope
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
           libc-headers = musl;
-          libc = musl;
           targetPlatform = hostPlatform;
         };
         gcc-latest = callPackage ./gcc/wrapper.nix {
@@ -541,7 +540,6 @@ lib.makeScope
           gcc-buildbuild = gcc-latest;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
-          libc = glibc;
           libc-headers = glibc;
           targetPlatform = hostPlatform;
         };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
index a8a8b6462b93..6957de683048 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  libc,
   buildPlatform,
   hostPlatform,
   targetPlatform,
@@ -104,7 +103,6 @@ bash.runCommand "${pname}-${common.version}"
 
       export CFLAGS="-O1"
       export CXXFLAGS="-O1"
-      export LDFLAGS="-Wl,-rpath,${libmpc}/lib,-rpath,${libmpfr}/lib,-rpath,${libgmp}/lib,-rpath-link,${libc}/lib"
       bash ${common.monorepoSrc}/configure \
         --prefix=$out \
         --build=${buildPlatform.config} \
