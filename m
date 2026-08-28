From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gccNGPackages.libgomp: only build where the threading model is pthreads
Date: Fri, 28 Aug 2026 03:01:41 +0000
Message-ID: <557234.patch.d606525b15d8@nixpkgs.nixlore.dev>
In-Reply-To: <557234@nixpkgs.nixlore.dev>
References: <557234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557234/commits/d606525b15d877ffd7aee2eee3009173227cb6d8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgomp` is OpenMP on top of pthreads, and building it anywhere else is
not a silent mistake: its own configure hard errors with

    configure: error: Pthreads are required to build libgomp

which currently makes `stdenv.cc` unbuildable for those targets, since the
wrapper refers to `libgomp` for its `-B` and `-I` flags.

So gate it on the threading model rather than on the platform. Windows is
what prompted this, but the platform is the wrong question: Cygwin does
have pthreads, and a MinGW toolchain built against `winpthreads` would too.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../compilers/gcc/ng/common/default.nix       | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 64f39dbaff74..5e49aa2f85f8 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -28,6 +28,17 @@ assert lib.assertMsg (lib.xor (gitRelease != null) (officialRelease != null)) (
 let
   monorepoSrc' = monorepoSrc;
 
+  # libgomp is OpenMP on top of pthreads, and will refuse to build with
+  # any other threading model.
+  hasLibgomp = targetGccPackages.libgcc.threadModel == "posix";
+
+  libgompCflags = lib.optionals hasLibgomp [
+    "-B${targetGccPackages.libgomp}/lib"
+  ];
+  libgompIncludeCflags = lib.optionals hasLibgomp [
+    "-I${targetGccPackages.libgomp}/lib/gcc/${metadata.release_version}/include"
+  ];
+
   metadata = rec {
     inherit
       (import ./common-let.nix {
@@ -129,7 +140,9 @@ makeScopeWithSplicing' {
           "-B${targetGccPackages.libgcc}/lib"
           "-B${targetGccPackages.libssp}/lib"
           "-B${targetGccPackages.libatomic}/lib"
-          "-B${targetGccPackages.libgomp}/lib"
+        ]
+        ++ libgompCflags
+        ++ [
           "-B${targetGccPackages.libstdcxx}/lib"
           "-B${targetGccPackages.libgfortran}/lib/"
         ];
@@ -146,9 +159,9 @@ makeScopeWithSplicing' {
           "-B${targetGccPackages.libgcc}/lib"
           "-B${targetGccPackages.libssp}/lib"
           "-B${targetGccPackages.libatomic}/lib"
-          "-B${targetGccPackages.libgomp}/lib"
-          "-I${targetGccPackages.libgomp}/lib/gcc/${metadata.release_version}/include"
-        ];
+        ]
+        ++ libgompCflags
+        ++ libgompIncludeCflags;
       };
 
       gcc = wrapCCWith {
@@ -162,14 +175,16 @@ makeScopeWithSplicing' {
           "-B${targetGccPackages.libgcc}/lib"
           "-B${targetGccPackages.libssp}/lib"
           "-B${targetGccPackages.libatomic}/lib"
-          "-B${targetGccPackages.libgomp}/lib"
+        ]
+        ++ libgompCflags
+        ++ [
           # `libcxx` above tells cc-wrapper where the C++ *headers* are; it does
           # not put the library itself on the link path for a GNU compiler. So
           # every C++ link failed with `cannot find -lstdc++` until this was
           # added, in the same style as the other runtime libraries.
           "-B${targetGccPackages.libstdcxx}/lib"
-          "-I${targetGccPackages.libgomp}/lib/gcc/${metadata.release_version}/include"
-        ];
+        ]
+        ++ libgompIncludeCflags;
       };
 
       # Stage 1 of the bootstrap chain; see ../README.md.
