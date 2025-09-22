From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 19:20:55 +0000
Message-ID: <444470.rc2369991862@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369286692@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369286692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369991862
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/cygwin-remove-unix-define.patch b/pkgs/development/compilers/gcc/patches/cygwin-remove-unix-define.patch

```patch
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 5a20add08f24..137f353b52f8 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -20,6 +20,7 @@
   hostPlatform,
   noSysDirs,
   buildPlatform,
+  buildPackages,
   fetchurl,
   withoutTargetLibc,
   threadsCross,
@@ -225,9 +226,17 @@ in
 )
 
 ++ optional targetPlatform.isWindows [
-  ./libstdc-fix-compilation-in-freestanding-win32.patch
+  (buildPackages.fetchpatch {
+    name = "libstdc-fix-compilation-in-freestanding-win32.patch";
+    url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-2-corngood@gmail.com/raw";
+    hash = "sha256-+EYW9lG8CviVX7RyNHp+iX+8BRHUjt5b07k940khbbY=";
+  })
 ]
 
 ++ optional targetPlatform.isCygwin [
-  ./cygwin-remove-unix-define.patch
+  (buildPackages.fetchpatch {
+    name = "cygwin-use-builtin_define_std-for-unix.patch";
+    url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-3-corngood@gmail.com/raw";
+    hash = "sha256-8I2G4430gkYoWgUued4unqhk8ZCajHf1dcivAeuLZ0E=";
+  })
 ]
```

What do you think about this?  Using the existing `fetchpatch` causes infinite recursion.  I didn't touch the other `fetchpatch` references (yet).
