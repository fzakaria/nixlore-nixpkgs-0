From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: add canReloc for whether relocatable code objects are supported
Date: Sun, 15 Mar 2026 18:32:22 +0000
Message-ID: <500172.patch.56ce8eb4f4b9@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172/commits/56ce8eb4f4b91d1f8e1c1588f40c3604a54422aa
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
index b4f6c13feafa..e412027b6726 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -255,6 +255,25 @@ let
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
index f7a19a73673b..f4cc9728cc8d 100644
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
