From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stdenv: add canReloc for whether relocatable code objects are supported
Date: Thu, 30 Apr 2026 23:24:29 +0000
Message-ID: <515233.patch.5e6376f69bec@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233/commits/5e6376f69bece95ece720d1784525dbdf201cffe
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

necessary to decouple this from hasSharedLibraries since pkgsStatic's
hasSharedLibraries is false but we need relocatable objects for static-pie

linux-musl-gcc-15.2.0-lib/x86_64-unknown-linux-musl/lib/libstdc++.a(bad_alloc.o):
  relocation R_X86_64_32 against `.rodata._ZNKSt9bad_alloc4whatEv.str1.1' can not
  be used when making a PIE object; recompile with -fPIE
---
 lib/systems/default.nix                    | 19 +++++++++++++++++++
 pkgs/development/compilers/gcc/default.nix |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index f60ece0c8f5c..a5ab79ac5a80 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -256,6 +256,25 @@ let
           )
           && !isStatic;
 
+        # FIXME: placeholder name and probably should compose to create hasSharedLibraries
+        # instead of duplicating.
+        # Whether the platform supports relocatable / position-independent code natively
+        # even if shared libraries are disabled (so true in pkgsStatic on x86_64-linux)
+        # Bare metal targets — arm-none-eabi, various embedded … — lack such support
+        canReloc =
+          with final;
+          isAndroid
+          || isGnu
+          || isMusl
+          || isDarwin
+          || isSunOS
+          || isOpenBSD
+          || isFreeBSD
+          || isNetBSD
+          || isCygwin
+          || isMinGW
+          || isWindows;
+
         # The difference between `isStatic` and `hasSharedLibraries` is mainly the
         # addition of the `staticMarker` (see make-derivation.nix).  Some
         # platforms, like embedded machines without a libc (e.g. arm-none-eabi)
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index fa2c3c2f978e..e5537117a9c7 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -19,7 +19,7 @@
   cargo,
   staticCompiler ? false,
   enableShared ? stdenv.targetPlatform.hasSharedLibraries,
-  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,
+  enableDefaultPie ? stdenv.targetPlatform.canReloc,
   enableLTO ? stdenv.hostPlatform.hasSharedLibraries,
   texinfo ? null,
   perl ? null, # optional, for texi2pod (then pod2man)
