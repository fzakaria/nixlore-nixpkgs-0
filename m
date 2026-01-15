From: "umbrageodotus" <aestolfo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.examples: Add LLVM x86-64 UCRT platform and clean up
Date: Thu, 15 Jan 2026 14:55:22 +0000
Message-ID: <480388.patch.e327b328ce8f@nixpkgs.nixlore.dev>
In-Reply-To: <480388@nixpkgs.nixlore.dev>
References: <480388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480388/commits/e327b328ce8f4b43f541093f79d785157fb886ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eveeifyeve <88671402+Eveeifyeve@users.noreply.github.com>
(cherry picked from commit 7d034687f2e7f87a3b460c687d3b670fe3fe0c44)
---
 lib/systems/examples.nix         | 31 ++++++++++++++++++++++++-------
 pkgs/top-level/release-cross.nix | 11 ++++++-----
 2 files changed, 30 insertions(+), 12 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index d05c05910523..64f329f2a3db 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -341,32 +341,49 @@ rec {
   # Windows
   #
 
-  # 32 bit mingw-w64
-  mingw32 = {
+  # mingw-w64 with MSVCRT for i686
+  mingw-msvcrt-i686 = {
     config = "i686-w64-mingw32";
     libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
   };
 
-  # 64 bit mingw-w64
-  mingwW64 = {
+  # mingw-w64 with MSVCRT for x86_64
+  mingw-msvcrt-x86_64 = {
     # That's the triplet they use in the mingw-w64 docs.
     config = "x86_64-w64-mingw32";
     libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
   };
 
-  ucrt64 = {
+  # mingw-w64 with UCRT for x86_64, default compiler
+  mingw-ucrt-x86_64 = {
     config = "x86_64-w64-mingw32";
     libc = "ucrt"; # This distinguishes the mingw (non posix) toolchain
   };
 
-  # LLVM-based mingw-w64 for ARM
-  ucrtAarch64 = {
+  # mingw-w64 with UCRT for x86_64, LLVM
+  mingw-ucrt-x86_64-llvm = {
+    config = "x86_64-w64-mingw32";
+    libc = "ucrt";
+    rust.rustcTarget = "x86_64-pc-windows-gnullvm";
+    useLLVM = true;
+  };
+
+  # mingw-w64 with ucrt for Aarch64, default compiler (which is LLVM
+  # because GCC does not support this platform yet).
+  mingw-ucrt-aarch64 = {
     config = "aarch64-w64-mingw32";
     libc = "ucrt";
     rust.rustcTarget = "aarch64-pc-windows-gnullvm";
     useLLVM = true;
   };
 
+  # mingw-64 back compat
+  # TODO: Warn after 26.05, and remove after 26.11.
+  mingw32 = mingw-msvcrt-i686;
+  mingwW64 = mingw-msvcrt-x86_64;
+  ucrt64 = mingw-ucrt-x86_64;
+  ucrtAarch64 = mingw-ucrt-aarch64;
+
   # Target the MSVC ABI
   x86_64-windows = {
     config = "x86_64-pc-windows-msvc";
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index c40423412adc..d97bdb65a1ae 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -204,11 +204,12 @@ in
     }
   );
 
-  # Test some cross builds on 32 bit mingw-w64
-  crossMingw32 = mapTestOnCross systems.examples.mingw32 windowsCommon;
-
-  # Test some cross builds on 64 bit mingw-w64
-  crossMingwW64 = mapTestOnCross systems.examples.mingwW64 windowsCommon;
+  # Test some cross builds on various mingw-w64 platforms
+  crossMingw32 = mapTestOnCross systems.examples.mingw-msvcrt-i686 windowsCommon;
+  cross-mingw-msvcrt-x86_64 = mapTestOnCross systems.examples.mingw-msvcrt-x86_64 windowsCommon;
+  cross-mingw-ucrt-x86_64 = mapTestOnCross systems.examples.mingw-ucrt-x86_64 windowsCommon;
+  cross-mingw-ucrt-x86_64-llvm = mapTestOnCross systems.examples.mingw-ucrt-x86_64-llvm windowsCommon;
+  cross-mingw-ucrt-aarch64 = mapTestOnCross systems.examples.mingw-ucrt-aarch64 windowsCommon;
 
   x86_64-cygwin = mapTestOnCross systems.examples.x86_64-cygwin cygwinCommon;
 
