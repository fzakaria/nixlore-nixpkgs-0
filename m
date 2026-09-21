From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] go_1_{26,27}: remove useless mingw dependency
Date: Mon, 21 Sep 2026 23:09:34 +0000
Message-ID: <565671.patch.f216969a0254@nixpkgs.nixlore.dev>
In-Reply-To: <565671@nixpkgs.nixlore.dev>
References: <565671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565671/commits/f216969a02544f4f6f147d232263f3dcba7d399a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depsTargetTarget is used for packages that the compiler needs to
know about at build-time, in the form which they will run on the
target platform. (e.g., this makes a dependency for the compiler
on the dependency which has been cross-compiled to the target.)

The Go toolchain itself certainly has no need to know at build-time
about this dependency; Go relies on the mingw compiler to compile
CGo for Windows, which handles the dependency (if any) itself.

The dependency also isn't propagated, so any users would have had
to specify the dependency itself. Therefore, I think the risk of
breakage here is very slim.

Drop the pointless dependency and get rid of targetPlatform-variance
for most common platforms.
---
 pkgs/development/compilers/go/generic.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index d0cdb35e5f9f..dd9973187819 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -6,7 +6,6 @@
   iana-etc,
   mailcap,
   buildPackages,
-  targetPackages,
   # for testing
   callPackage,
 }:
@@ -37,8 +36,6 @@ lib.extendMkDerivation {
         ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
         ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
-      depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads;
-
       postPatch = ''
         patchShebangs .
       '';
