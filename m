From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixd: make meson actually use llvm-config
Date: Wed, 30 Sep 2026 10:12:58 +0000
Message-ID: <568564.patch.19b6c6d58835@nixpkgs.nixlore.dev>
In-Reply-To: <568564@nixpkgs.nixlore.dev>
References: <568564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568564/commits/19b6c6d58835d168fd531a2c11607182d2a5e4a2
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since CMake was also specified in nativeBuildInputs, Meson would go
ahead and use CMake to discover LLVM instead of llvm-config, resulting
in a few configure warnings due to (presumably) bugs in some CMake
module.
---
 .../tools/language-servers/nixd/default.nix         | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 517a5f77d2d7..4fc0731c5523 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
   boost,
   gtest,
   llvmPackages,
@@ -39,7 +38,6 @@ let
       ninja
       python3
       pkg-config
-      llvmPackages.llvm # workaround for a meson bug, where llvm-config is not found, making the build fail
     ];
 
     mesonBuildType = "release";
@@ -148,7 +146,16 @@ in
         zlib
       ];
 
-      nativeBuildInputs = common.nativeBuildInputs ++ [ cmake ];
+      nativeBuildInputs = common.nativeBuildInputs ++ [
+        # Meson can use either llvm-config (which lives in libllvm.dev) or CMake to find LLVM
+        # Since finding LLVM via CMake is more fragile, prefer llvm-config
+        (lib.getDev llvmPackages.libllvm)
+      ];
+
+      # Required when cross compiling to make Meson find llvm-config-native
+      preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+        export PATH="${lib.getDev llvmPackages.llvm}/bin:$PATH"
+      '';
 
       mesonFlags = [ (lib.mesonBool "llvm_static" true) ];
 
