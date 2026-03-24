From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gcc: fix libgomp build with glibc 2.43 C23 const-preserving strchr
Date: Tue, 24 Mar 2026 03:54:06 +0000
Message-ID: <502924.patch.b5161b933765@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924/commits/b5161b933765df5ddf7a84c7935d3e657520a0bf
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc 2.43 implements C23 const-preserving macros for strchr and
similar functions. This causes -Werror=discarded-qualifiers in
libgomp/affinity-fmt.c when building GCC 15.2.0.

Backport upstream fix from gcc commit 9c9d3aef2f66. Uses
--replace-fail so the build will fail when GCC ships the fix
(>= 15.3 or >= 16.1), prompting removal of this workaround.
---
 pkgs/development/compilers/gcc/default.nix               | 6 ++++++
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f7a19a73673b..5f8df137e848 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -254,6 +254,12 @@ pipe
           echo "  Actual: '${version}'"
           exit 1
         fi
+
+        # Fix libgomp build with glibc 2.43 C23 const-preserving strchr
+        # https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=9c9d3aef2f66625d9cb03ef4baee10ed6648e681
+        # Remove when GCC >= 15.3 or >= 16.1
+        substituteInPlace libgomp/affinity-fmt.c \
+          --replace-fail 'char *q = strchr' 'const char *q = strchr'
       ''
       # This should kill all the stdinc frameworks that gcc and friends like to
       # insert into default search paths.
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 3a8250b6a2c7..a1ce6b2fb6f0 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -116,6 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs libbacktrace/install-debuginfo-for-buildid.sh
     patchShebangs runtest
+
+    # Fix libgomp build with glibc 2.43 C23 const-preserving strchr
+    # https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=9c9d3aef2f66625d9cb03ef4baee10ed6648e681
+    # Remove when GCC >= 15.3 or >= 16.1
+    substituteInPlace libgomp/affinity-fmt.c \
+      --replace-fail 'char *q = strchr' 'const char *q = strchr'
   ''
   # This should kill all the stdinc frameworks that gcc and friends like to
   # insert into default search paths.
