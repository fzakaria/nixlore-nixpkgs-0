From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_17: init at 0.17.0
Date: Fri, 02 Oct 2026 17:37:28 +0000
Message-ID: <569523.patch.292acc72f04e@nixpkgs.nixlore.dev>
In-Reply-To: <569523@nixpkgs.nixlore.dev>
References: <569523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569523/commits/292acc72f04e38df8c17a1f83e4cd6188d52b918
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/default.nix | 5 +++++
 pkgs/development/compilers/zig/generic.nix | 6 +++++-
 pkgs/top-level/all-packages.nix            | 2 ++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index 079b539948da..dbde4cc37479 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -5,6 +5,7 @@
   llvmPackages_19,
   llvmPackages_20,
   llvmPackages_21,
+  llvmPackages_22,
   zigVersions ? { },
 }:
 let
@@ -25,6 +26,10 @@ let
       llvmPackages = llvmPackages_21;
       hash = "sha256-2sTMhaasyrKoBnyH/hQrNCbi0Vh6HekIrpE4XkyQulQ=";
     };
+    "0.17.0" = {
+      llvmPackages = llvmPackages_22;
+      hash = "sha256-dXy3DrGQHDpXCnr+Wi/1tPEktPm9bBDJQiQ/0VyiMaM=";
+    };
   }
   // zigVersions;
 
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 1e6a3fc99a9c..70076fbc9913 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -102,7 +102,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   postBuild =
-    if lib.versionAtLeast finalAttrs.version "0.14" then
+    if lib.versionAtLeast finalAttrs.version "0.17" then
+      ''
+        ZIG_LIB_DIR=$(pwd)/stage3/lib/zig stage3/bin/zig build langref -Dversion-string=${finalAttrs.version}
+      ''
+    else if lib.versionAtLeast finalAttrs.version "0.14" then
       ''
         stage3/bin/zig build langref --zig-lib-dir $(pwd)/stage3/lib/zig
       ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82a727f7329c..124b9457e3ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6713,12 +6713,14 @@ with pkgs;
       zig_0_14 = zigPackages."0.14";
       zig_0_15 = zigPackages."0.15";
       zig_0_16 = zigPackages."0.16";
+      zig_0_17 = zigPackages."0.17";
     })
     zigPackages
     zig_0_13
     zig_0_14
     zig_0_15
     zig_0_16
+    zig_0_17
     ;
 
   # If this is updated, the default zls version should also be updated to match the default zig version.
