From: "JD Flamm" <judsonwebdesign@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Wed, 15 Jul 2026 19:10:55 +0000
Message-ID: <542332.patch.0c841ee8dacc@nixpkgs.nixlore.dev>
In-Reply-To: <542332@nixpkgs.nixlore.dev>
References: <542332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542332/commits/0c841ee8dacc0a85a9bd35df38b66a74d76fb8c0
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guard the substituteInPlace that strips -mtls-dialect=gnu2 with
lib.optionalString so it only runs when the flag could actually
be present:

  targetPlatform.isLinux && targetPlatform.isx86
  && lib.versionAtLeast (lib.getVersion clang) "19.1"

This matches the condition the cc-wrapper uses when adding the
flag, preventing breakage on Darwin and aarch64-linux where the
option does not exist in the wrapper scripts.

Assisted-by: OpenClaw (friendli/zai-org/GLM-5.2)
---
 .../compilers/swift/compiler/default.nix           | 12 +++++++++++-
 .../compilers/swift/wrapper/default.nix            | 14 ++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 2f6fa2a9450f..4c81afa231d7 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -120,7 +120,17 @@ let
       + ''
         substituteInPlace $out/nix-support/cc-cflags \
           --replace-fail " -resource-dir=$out/resource-root" ""
-      '';
+      ''
+      +
+        lib.optionalString
+          (targetPlatform.isLinux && targetPlatform.isx86 && lib.versionAtLeast (lib.getVersion clang) "19.1")
+          ''
+            # Swift bundles Clang 16, which predates -mtls-dialect=gnu2
+            # support (added in Clang 19.1). The cc-wrapper adds it based
+            # on the system Clang version, so strip it here.
+            substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
+              --replace-fail "'-mtls-dialect=gnu2'" ""
+          '';
   });
 
   # Build a tool used during the build to create a custom clang wrapper, with
diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
index e446bec66868..3c04735b806d 100644
--- a/pkgs/development/compilers/swift/wrapper/default.nix
+++ b/pkgs/development/compilers/swift/wrapper/default.nix
@@ -42,6 +42,20 @@ stdenv.mkDerivation (
               "-resource-dir=$out/resource-root" \
               "-resource-dir=${lib.getLib swift}/lib/swift/clang"
         ''
+        +
+          lib.optionalString
+            (
+              stdenv.targetPlatform.isLinux
+              && stdenv.targetPlatform.isx86
+              && lib.versionAtLeast (lib.getVersion clang) "19.1"
+            )
+            ''
+              # Swift bundles Clang 16, which predates -mtls-dialect=gnu2
+              # support (added in Clang 19.1). The cc-wrapper adds it based
+              # on the system Clang version, so strip it here.
+              substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
+                --replace-fail "'-mtls-dialect=gnu2'" ""
+            ''
         # We need the libc++ headers corresponding to the LLVM version of
         # Swift’s Clang.
         + lib.optionalString (clang.libcxx != null) ''
