From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] minimal-bootstrap: Configurable dynamic linker and static-libgcc in GCC wrapper
Date: Wed, 17 Jun 2026 10:55:46 +0000
Message-ID: <532618.patch.1f0dd24d5e23@nixpkgs.nixlore.dev>
In-Reply-To: <532618@nixpkgs.nixlore.dev>
References: <532618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532618/commits/1f0dd24d5e2353764fd75e5b968088e192a5dd4b
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration can be automated once proper cross-compilation
infrastructure is added.
---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix     | 2 ++
 pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 087c0c18637d..d7fe80400282 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -168,6 +168,8 @@ lib.makeScope
           libc = musl;
           libgcc = gcc-latest-unwrapped;
           libstdcxx = gcc-latest-unwrapped;
+          dynamicLinkerGlob = "${musl}/lib/libc.so";
+          staticLibgcc = true;
         };
 
         gnugrep = callPackage ./gnugrep {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
index d735b54205b0..cf79c67287bd 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.nix
@@ -13,12 +13,12 @@
   gcc-unwrapped,
   binutils,
   bash,
+  dynamicLinkerGlob,
+  staticLibgcc,
 }:
 let
   pname = "gcc-wrapper";
-  extraFlags = "-static-libgcc ";
-  # only supports musl for now
-  dynamicLinkerGlob = "${libc}/lib/libc.so";
+  extraFlags = lib.optionalString staticLibgcc "-static-libgcc ";
 in
 bash-build.runCommand "${pname}-${gcc-unwrapped.version}"
   {
