From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gforth: 0.7.9_20230518 -> 0.7.9_20251001
Date: Wed, 08 Oct 2025 07:00:18 +0000
Message-ID: <449792.patch.ccb42ee41685@nixpkgs.nixlore.dev>
In-Reply-To: <449792@nixpkgs.nixlore.dev>
References: <449792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449792/commits/ccb42ee41685f9695b20b069686379f154b7a871
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the last update, the gforth code executed during build started to
use inaccessible directories during the nix build sandbox. Thus, I
patched the code to use working alternatives:

- Instead of using `/sys/devices/system/cpu/present` to get the number
  of cores, now it uses `nproc`
- Instead of creating a temporary dir in `~/.cache` it creates it on the
  current build directory
---
 pkgs/by-name/gf/gforth/package.nix               |  8 ++++++--
 .../gf/gforth/use-nproc-instead-of-fhs.patch     | 16 ++++++++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index 28862942a62a..4386164e23b2 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   texinfo,
   libffi,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -16,16 +17,19 @@ in
 stdenv.mkDerivation rec {
 
   pname = "gforth";
-  version = "0.7.9_20230518";
+  version = "0.7.9_20251001";
 
   src = fetchFromGitHub {
     owner = "forthy42";
     repo = "gforth";
     rev = version;
-    hash = "sha256-rXtmmENBt9RMdLPq8GDyndh4+CYnCmz6NYpe3kH5OwU=";
+    hash = "sha256-u9snXcFa/YYvITgMBY8FRYyyLFhHCP6hWA5ljwdKGLk=";
   };
 
+  patches = [ ./use-nproc-instead-of-fhs.patch ];
+
   nativeBuildInputs = [
+    writableTmpDirAsHomeHook
     autoreconfHook
     texinfo
     bootForth
diff --git a/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch b/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
new file mode 100644
index 000000000000..b4dec2626a54
--- /dev/null
+++ b/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
@@ -0,0 +1,16 @@
+diff --git i/cilk.fs w/cilk.fs
+index 9c675d06..df858f3d 100644
+--- i/cilk.fs
++++ w/cilk.fs
+@@ -25,9 +25,8 @@ e? os-type 2dup s" darwin" string-prefix? -rot s" openbsd" string-prefix? or [IF
+     s>number drop
+     r> free throw
+ [ELSE] e? os-type s" linux" search nip nip [IF]
+-	s" /sys/devices/system/cpu/present" slurp-file over >r
+-	#lf -scan '-' $split 2nip
+-	s>number drop 1+
++	s" nproc" r/o open-pipe throw slurp-fid over >r
++	s>number drop
+ 	r> free throw
+     [ELSE]
+ 	1 \ we don't know
