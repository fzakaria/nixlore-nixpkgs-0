From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvmPackages.compiler-rt-libc: fix build for Android
Date: Wed, 06 Aug 2025 15:09:58 +0000
Message-ID: <431477.patch.462b7326d13e@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477/commits/462b7326d13ecfbd88a3505a54f930c161f02e59
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix      |  5 ++++-
 pkgs/development/compilers/llvm/common/default.nix     | 10 +++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index b258e0b543a3..e7ad512911ef 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -42,7 +42,10 @@ let
   haveLibcxx = stdenv.cc.libcxx != null;
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
   inherit (stdenv.hostPlatform) isMusl isWindows isAndroid;
-  noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
+  # On Android there's a weird error stating SSIZE_MAX doesn't exist.
+  # https://github.com/NixOS/nixpkgs/issues/380604#issuecomment-3159316203
+  # TODO: Figure out how to build sanitizers for Android
+  noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows || isAndroid;
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index bb6631b60f5b..2ac578ea9b59 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -373,6 +373,8 @@ let
 
       # This is an "oddly ordered" bootstrap just for Darwin. Probably
       # don't want it otherwise.
+      # Also used on Android to get compiler-rt-libc building without
+      # compiler-rt-no-libc and libunwind.
       clangNoCompilerRtWithLibc = wrapCCWith rec {
         cc = tools.clang-unwrapped;
         libcxx = null;
@@ -417,7 +419,13 @@ let
               if args.stdenv.hostPlatform.isDarwin then
                 overrideCC darwin.bootstrapStdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
               else if args.stdenv.hostPlatform.useLLVM or false then
-                overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
+                if args.stdenv.hostPlatform.isAndroid then
+                  # compiler-rt-no-libc isn't needed for compiler-rt-libc's build on Android
+                  overrideCC args.stdenv buildLlvmTools.clangNoCompilerRtWithLibc
+                else
+                  # `libxcrypt` fails to build without compiler-rt
+                  # See: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2263654078
+                  overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
               else
                 args.stdenv;
           in
