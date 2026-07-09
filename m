From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] gnat{13, 14, 15, 16}: fix Ada trampolines on Darwin
Date: Thu, 09 Jul 2026 10:25:11 +0000
Message-ID: <539937.patch.3295138139f4@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937/commits/3295138139f44c601596e55372d31ac7396abdb7
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use heap trampolines for Ada on all Darwin targets.
---
 .../compilers/gcc/patches/default.nix         |  2 ++
 .../gcc/patches/gnat-darwin-trampoline.patch  | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/patches/gnat-darwin-trampoline.patch

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index c9ff40d8de57..87c7f36198a0 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -176,6 +176,8 @@ optionals noSysDirs (
   is13 && langAda && stdenv.targetPlatform.isDarwin
 ) ./13/gnat13-aarch64-darwin-trampoline.patch
 
+++ optional (langAda && stdenv.targetPlatform.isDarwin) ./gnat-darwin-trampoline.patch
+
 ++ optional (targetPlatform.isWindows || targetPlatform.isCygwin) (fetchpatch {
   name = "libstdc-fix-compilation-in-freestanding-win32.patch";
   url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-2-corngood@gmail.com/raw";
diff --git a/pkgs/development/compilers/gcc/patches/gnat-darwin-trampoline.patch b/pkgs/development/compilers/gcc/patches/gnat-darwin-trampoline.patch
new file mode 100644
index 000000000000..00aae7f49fc6
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/gnat-darwin-trampoline.patch
@@ -0,0 +1,22 @@
+Ada makes extensive use of nested functions, and gcc by default uses trampolines
+to avoid using fat pointers (carry link to parent stack frame along with link to
+actual function body). However, executable stack has been disabled on darwin
+since version 20 (macOS 11). Thus, make heap trampolines unconditionally used on
+darwin as we only support macOS version 13+
+--- a/gcc/config.gcc
++++ b/gcc/config.gcc
+@@ -1177,13 +1177,13 @@ esac
+ # Figure out if we need to enable heap trampolines
+ # and variadic functions handling.
+ case ${target} in
+-aarch64*-*-darwin2*)
++aarch64*-*-darwin* | arm64*-*-darwin*)
+   # This applies to arm64 Darwin variadic funtions.
+   tm_defines="$tm_defines STACK_USE_CUMULATIVE_ARGS_INIT=1"
+   # Executable stack is forbidden.
+   tm_defines="$tm_defines HEAP_TRAMPOLINES_INIT=1"
+   ;;
+-*-*-darwin2*)
++*-*-darwin*)
+   tm_defines="$tm_defines STACK_USE_CUMULATIVE_ARGS_INIT=0"
+   # Currently, we do this for macOS 11 and above.
