From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] windows: declare the thread models, and mark the headers-only libc
Date: Fri, 28 Aug 2026 03:01:39 +0000
Message-ID: <557234.patch.bd68a4ac1427@nixpkgs.nixlore.dev>
In-Reply-To: <557234@nixpkgs.nixlore.dev>
References: <557234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557234/commits/bd68a4ac1427c49d7171214b4fdfe41186cd9061
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split GCC package set (`gccNGPackages`, opted into with `useGccNG`)
builds each runtime library separately, so the compiler is configured
independently of `libgcc` and `libstdc++` and the two can disagree about
threading. Rather than probe the compiler, those packages read the answer
from the package that decides it, through the same `passthru.threadModel`
that `glibc`, `musl` and NetBSD's `libc` already declare.

MinGW's libc has none of its own beyond the Win32 API, so it declares
`win32`. Past that the answer depends on which threading library a
toolchain is built against, so `mcfgthreads` declares `mcf` and
`winpthreads` `posix`. Nothing reads either yet.

The headers-only build is marked as such rather than given a model: it
exists only to get the libc compiled, and runtimes built against it stay
single-threaded.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/os-specific/windows/mcfgthreads/default.nix | 6 ++++++
 pkgs/os-specific/windows/mingw-w64/default.nix   | 5 +++++
 pkgs/os-specific/windows/mingw-w64/headers.nix   | 3 +++
 pkgs/os-specific/windows/mingw-w64/pthreads.nix  | 6 ++++++
 4 files changed, 20 insertions(+)

diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 975cc42697ad..356c2c100b01 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -37,6 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  # A libgcc built against this library gets the "mcf" threading model, which
+  # on Windows beats the "win32" model the bare libc offers. Same attribute a
+  # libc uses to declare what it provides; see `threadModel` in
+  # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix.
+  passthru.threadModel = "mcf";
+
   meta = {
     description = "Threading support library for Windows 7 and above";
     homepage = "https://github.com/lhmouse/mcfgthread/wiki";
diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index d183f505b3c6..e369876bd1d3 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation {
     (lib.enableFeature stdenv.hostPlatform.isAarch64 "libarm64")
   ];
 
+  # MinGW has no pthreads of its own; threading goes through the Win32 API
+  # declared by these headers. See `threadModel` in
+  # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix.
+  passthru.threadModel = "win32";
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index f86b55fff6cb..2e30bb95657f 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -23,6 +23,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    # Headers-only stand-in used to bootstrap a toolchain before the real libc
+    # exists: runtimes can compile against it, but not link.
+    headersOnly = true;
     tests = {
       inherit (nixosTests) wine;
     };
diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index 690bd7ecf662..4e3961c407d0 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -16,4 +16,10 @@ stdenv.mkDerivation {
   preConfigure = ''
     cd mingw-w64-libraries/winpthreads
   '';
+
+  # Supplies the pthreads API MinGW itself lacks, so a libgcc built against it
+  # gets the "posix" threading model rather than the bare libc's "win32". Same
+  # attribute a libc uses to declare what it provides; see `threadModel` in
+  # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix.
+  passthru.threadModel = "posix";
 }
