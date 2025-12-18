From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: improve support for structuredAttrs
Date: Thu, 18 Dec 2025 11:49:40 +0000
Message-ID: <471993.patch.07839bfa1252@nixpkgs.nixlore.dev>
In-Reply-To: <471993@nixpkgs.nixlore.dev>
References: <471993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471993/commits/07839bfa1252d91f7d2b3c347a9d36e06801fde9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/builder.nix          | 44 +++++++------------
 pkgs/development/compilers/gcc/default.nix    |  6 +--
 2 files changed, 19 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index b1b5daeb00f1..0f2eeec8d7bf 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -144,45 +144,33 @@ originalAttrs:
           # the startfiles.
           # FLAGS_FOR_TARGET are needed for the target libraries to receive the -Bxxx
           # for the startfiles.
-          makeFlagsArray+=(
-              "BUILD_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD"
-              "SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD"
-              "NATIVE_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY"
-
-              "LDFLAGS_FOR_BUILD=$EXTRA_LDFLAGS_FOR_BUILD"
-              #"LDFLAGS=$EXTRA_LDFLAGS"
-              "LDFLAGS_FOR_TARGET=$EXTRA_LDFLAGS_FOR_TARGET"
-
-              "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-              "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-              "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-
-              # It seems there is a bug in GCC 5
-              #"CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
-              #"CXXFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
-
-              "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-              "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
+          appendToVar makeFlags \
+              "BUILD_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD" \
+              "SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD" \
+              "NATIVE_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY" \
+              "LDFLAGS_FOR_BUILD=$EXTRA_LDFLAGS_FOR_BUILD" \
+              "LDFLAGS_FOR_TARGET=$EXTRA_LDFLAGS_FOR_TARGET" \
+              "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD" \
+              "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD" \
+              "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD" \
+              "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET" \
+              "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET" \
               "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-          )
 
           if test -z "''${targetConfig-}"; then
-              makeFlagsArray+=(
-                  "BOOT_CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
+              appendToVar makeFlags \
+                  "BOOT_CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS" \
                   "BOOT_LDFLAGS=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-              )
           fi
 
           if test "$withoutTargetLibc" == 1; then
               # We don't want the gcc build to assume there will be a libc providing
               # limits.h in this stage
-              makeFlagsArray+=(
+              appendToVar makeFlags \
                   'LIMITS_H_TEST=false'
-              )
           else
-              makeFlagsArray+=(
+              appendToVar makeFlags \
                   'LIMITS_H_TEST=true'
-              )
           fi
       fi
 
@@ -372,5 +360,7 @@ originalAttrs:
         ln -s "$lib/$targetConfig/lib" "$lib/lib"
       fi
     '';
+
+    # __structuredAttrs = true;
   }
 ))
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 7f5ba5aa8bf1..cc679b60da26 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -291,10 +291,8 @@ pipe
         )
       )
       + optionalString targetPlatform.isAvr ''
-        makeFlagsArray+=(
-           '-s' # workaround for hitting hydra log limit
-           'LIMITS_H_TEST=false'
-        )
+        # workaround for hitting hydra log limit
+        appendToVar makeFlags '-s' 'LIMITS_H_TEST=false'
       '';
 
       inherit
