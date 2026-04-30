From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Thu, 30 Apr 2026 23:24:30 +0000
Message-ID: <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233/commits/10d1e4bc7bcb7192da210fa52bd4d960a01276cc
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses --with-specs to convert -static to -static-pie.
Conceptually similar to --enable-default-pie.
Only applied if none of -r, -shared, or -no-pie are set.
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 6 ++++++
 pkgs/development/compilers/gcc/default.nix                | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index e2c735c0751f..007b85e8157d 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -21,6 +21,7 @@
   disableGdbPlugin ? !enablePlugin,
   enableShared,
   enableDefaultPie,
+  enableDefaultStaticPie,
   targetPrefix,
 
   langC,
@@ -286,6 +287,11 @@ let
     ++ lib.optionals enableDefaultPie [
       "--enable-default-pie"
     ]
+    ++ lib.optionals enableDefaultStaticPie [
+      # Conceptually similar to setting --enable-default-pie.
+      # static -> static-pie, skipped if -r or -shared or -no-pie are set.
+      "--with-specs=%{!r:%{!shared:%{!no-pie:%{static:%<static -static-pie}}}}"
+    ]
     ++ lib.optionals langJit [
       "--enable-host-shared"
     ]
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index e5537117a9c7..2011bc603da9 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -20,6 +20,7 @@
   staticCompiler ? false,
   enableShared ? stdenv.targetPlatform.hasSharedLibraries,
   enableDefaultPie ? stdenv.targetPlatform.canReloc,
+  enableDefaultStaticPie ? enableDefaultPie, # static -> static-pie
   enableLTO ? stdenv.hostPlatform.hasSharedLibraries,
   texinfo ? null,
   perl ? null, # optional, for texi2pod (then pod2man)
@@ -145,6 +146,7 @@ let
       enableMultilib
       enablePlugin
       enableShared
+      enableDefaultStaticPie
       fetchpatch
       fetchurl
       flex
