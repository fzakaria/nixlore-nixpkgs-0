From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] compilers/gcc: check condition before running overrideAttrs
Date: Tue, 28 Apr 2026 18:16:29 +0000
Message-ID: <514494.patch.8c25d39aa136@nixpkgs.nixlore.dev>
In-Reply-To: <514494@nixpkgs.nixlore.dev>
References: <514494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514494/commits/8c25d39aa1366ca6977e229ae591e5839c4d74e9
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/checksum.nix         | 12 ++---
 .../compilers/gcc/common/libgcc.nix           | 50 +++++++++----------
 2 files changed, 30 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
index a283d281c9ed..bc04b246c0c9 100644
--- a/pkgs/development/compilers/gcc/common/checksum.nix
+++ b/pkgs/development/compilers/gcc/common/checksum.nix
@@ -19,10 +19,11 @@ let
 in
 (
   pkg:
-  pkg.overrideAttrs (
-    previousAttrs:
-    lib.optionalAttrs enableChecksum {
-      outputs = previousAttrs.outputs ++ lib.optionals enableChecksum [ "checksum" ];
+  if !enableChecksum then
+    pkg
+  else
+    pkg.overrideAttrs (previousAttrs: {
+      outputs = previousAttrs.outputs ++ [ "checksum" ];
       # This is a separate phase because gcc assembles its phase scripts
       # in bash instead of nix (we should fix that).
       preFixupPhases = (previousAttrs.preFixupPhases or [ ]) ++ [ "postInstallSaveChecksumPhase" ];
@@ -49,6 +50,5 @@ in
         make -C gcc cc1-checksum.o cc1plus-checksum.o
         install -Dt $checksum/checksums/ gcc/cc*-checksum.o
       '';
-    }
-  )
+    })
 )
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index c9f6a7793344..51f41ea33fa4 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -22,22 +22,20 @@ lib.pipe drv
 
       (
         pkg:
-        pkg.overrideAttrs (
-          previousAttrs:
-          lib.optionalAttrs
-            (
-              (!lib.systems.equals targetPlatform hostPlatform)
-              && (enableShared || targetPlatform.isMinGW)
-              && withoutTargetLibc
-            )
-            {
-              makeFlags = [
-                "all-gcc"
-                "all-target-libgcc"
-              ];
-              installTargets = "install-gcc install-target-libgcc";
-            }
-        )
+        if
+          (!lib.systems.equals targetPlatform hostPlatform)
+          && (enableShared || targetPlatform.isMinGW)
+          && withoutTargetLibc
+        then
+          pkg.overrideAttrs (previousAttrs: {
+            makeFlags = [
+              "all-gcc"
+              "all-target-libgcc"
+            ];
+            installTargets = "install-gcc install-target-libgcc";
+          })
+        else
+          pkg
       )
 
     ]
@@ -70,21 +68,20 @@ lib.pipe drv
 
         (
           pkg:
-          pkg.overrideAttrs (
-            previousAttrs:
-            lib.optionalAttrs useLibgccFromTargetLibc {
+          if useLibgccFromTargetLibc then
+            pkg.overrideAttrs (previousAttrs: {
               passthru = (previousAttrs.passthru or { }) // {
                 inherit (libcCross) libgcc;
               };
-            }
-          )
+            })
+          else
+            pkg
         )
 
         (
           pkg:
-          pkg.overrideAttrs (
-            previousAttrs:
-            lib.optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
+          if ((!langC) || langJit || enableLibGccOutput) then
+            pkg.overrideAttrs (previousAttrs: {
               outputs = previousAttrs.outputs ++ lib.optionals enableLibGccOutput [ "libgcc" ];
               # This is a separate phase because gcc assembles its phase scripts
               # in bash instead of nix (we should fix that).
@@ -172,8 +169,9 @@ lib.pipe drv
                     patchelf --set-rpath "" $libgcc/lib/libgcc_s.so.${libgcc_s-version-major}
                   ''
                 );
-            }
-          )
+            })
+          else
+            pkg
         )
       ]
     )
