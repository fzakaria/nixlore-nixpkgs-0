From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remake: fix build with gcc15
Date: Sun, 01 Feb 2026 21:21:32 +0000
Message-ID: <486036.patch.70b9d9ccb9a3@nixpkgs.nixlore.dev>
In-Reply-To: <486036@nixpkgs.nixlore.dev>
References: <486036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486036/commits/70b9d9ccb9a395ee2914e8927fc7e3aa19638ef5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically this error:

  In file included from command/break.c:30:
  command/../../src/makeint.h:616:7: error: conflicting types for 'getcwd'; have 'char *(void)'
    616 | char *getcwd ();
        |       ^~~~~~
  In file included from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/features.h:511,
                   from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/alloca.h:21,
                   from command/../../src/makeint.h:35:
  /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/unistd.h:111:1: note: previous definition of 'getcwd' with type 'char *(char *, size_t)' {aka 'char *(char *, long unsigned int)'}
    111 | __NTH (getcwd (__fortify_clang_overload_arg (char *, , __buf), size_t __size))
        | ^~~~~

Upstream has already fixed it in their development branch, so
fetch/apply their patch.
---
 pkgs/by-name/re/remake/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/remake/package.nix b/pkgs/by-name/re/remake/package.nix
index 0e7b2c31ec1a..65bca6e19bbb 100644
--- a/pkgs/by-name/re/remake/package.nix
+++ b/pkgs/by-name/re/remake/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   readline,
   guileSupport ? false,
@@ -21,6 +22,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./glibc-2.27-glob.patch
+    (fetchpatch {
+      name = "gcc15-tolerance.patch";
+      url = "https://github.com/Trepan-Debuggers/remake/commit/15f36a69b1a7798fa836d849c68c0fa5cd1dae6f.patch";
+      hash = "sha256-Pau0ho0stPFnJjsHKY6lIag/XV4A0bEKBLPp3XRcxc8=";
+    })
   ];
 
   nativeBuildInputs = [
