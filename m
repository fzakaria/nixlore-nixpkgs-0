From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmopolitan: 2.2 -> 4.0.2
Date: Mon, 15 Sep 2025 16:16:41 +0000
Message-ID: <443198.patch.461412c02314@nixpkgs.nixlore.dev>
In-Reply-To: <443198@nixpkgs.nixlore.dev>
References: <443198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443198/commits/461412c02314f800877729f83dcc474c230b0766
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmopolitan/cosmocc.nix     | 22 +++++++++++----
 pkgs/by-name/co/cosmopolitan/fix-paths.patch |  7 +++--
 pkgs/by-name/co/cosmopolitan/package.nix     | 28 +++++++++++++++-----
 3 files changed, 41 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/co/cosmopolitan/cosmocc.nix b/pkgs/by-name/co/cosmopolitan/cosmocc.nix
index 53e4ba8400e7..7bf803541f6e 100644
--- a/pkgs/by-name/co/cosmopolitan/cosmocc.nix
+++ b/pkgs/by-name/co/cosmopolitan/cosmocc.nix
@@ -1,14 +1,27 @@
-{ runCommand, cosmopolitan }:
+{
+  runCommand,
+  cosmopolitan,
+  unzip,
+  fetchurl,
+}:
 
 let
+  version = "3.9.2";
+  cosmocc-zip = fetchurl {
+    url = "https://github.com/jart/cosmopolitan/releases/download/${version}/cosmocc-${version}.zip";
+    sha256 = "sha256-9P8Tr2X80wnz8c/QQnWZb7f3KkiXcmYoqMnPcy6FAZM=";
+  };
+
   cosmocc =
     runCommand "cosmocc-${cosmopolitan.version}"
       {
         pname = "cosmocc";
         inherit (cosmopolitan) version;
 
+        nativeBuildInputs = [ unzip ];
+
         passthru.tests = {
-          cc = runCommand "c-test" { } ''
+          cc = runCommand "c-test" { nativeBuildInputs = [ unzip ]; } ''
             ${cosmocc}/bin/cosmocc ${./hello.c}
             ./a.out > $out
           '';
@@ -19,9 +32,8 @@ let
         };
       }
       ''
-        mkdir -p $out/bin
-        install ${cosmopolitan.dist}/tool/scripts/{cosmocc,cosmoc++} $out/bin
-        sed 's|/opt/cosmo\([ /]\)|${cosmopolitan.dist}\1|g' -i $out/bin/*
+        mkdir -p $out
+        unzip -qo ${cosmocc-zip} -d $out
       '';
 in
 cosmocc
diff --git a/pkgs/by-name/co/cosmopolitan/fix-paths.patch b/pkgs/by-name/co/cosmopolitan/fix-paths.patch
index 85c59f3f12a3..24ca1ae208ea 100644
--- a/pkgs/by-name/co/cosmopolitan/fix-paths.patch
+++ b/pkgs/by-name/co/cosmopolitan/fix-paths.patch
@@ -1,12 +1,11 @@
 --- a/test/tool/plinko/plinko_test.c
 +++ b/test/tool/plinko/plinko_test.c
-@@ -91,8 +91,8 @@ TEST(plinko, worksOrPrintsNiceError) {
+@@ -89,7 +89,7 @@ TEST(plinko, worksOrPrintsNiceError) {
      sigaction(SIGQUIT, &savequit, 0);
      sigaction(SIGPIPE, &savepipe, 0);
      sigprocmask(SIG_SETMASK, &savemask, 0);
-     execve("bin/plinko.com", (char *const[]){"bin/plinko.com", 0},
--           (char *const[]){0});
-+           (char *const[]){"PATH=@coreutils@/bin", 0});
+-    execve("bin/plinko", (char *const[]){"bin/plinko", 0}, (char *const[]){0});
++    execve("bin/plinko", (char *const[]){"bin/plinko", 0}, (char *const[]){"PATH=@coreutils@/bin", 0});
      _exit(127);
    }
    close(pfds[0][0]);
diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
index be57b9ed5d4d..cd72590a18e3 100644
--- a/pkgs/by-name/co/cosmopolitan/package.nix
+++ b/pkgs/by-name/co/cosmopolitan/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   bintools-unwrapped,
   callPackage,
   coreutils,
@@ -9,15 +10,23 @@
   unzip,
 }:
 
+let
+  bootstrap-version = "3.9.2";
+  cosmocc-zip = fetchurl {
+    url = "https://github.com/jart/cosmopolitan/releases/download/${bootstrap-version}/cosmocc-${bootstrap-version}.zip";
+    sha256 = "sha256-9P8Tr2X80wnz8c/QQnWZb7f3KkiXcmYoqMnPcy6FAZM=";
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "cosmopolitan";
-  version = "2.2";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "jart";
     repo = "cosmopolitan";
     rev = finalAttrs.version;
-    hash = "sha256-DTL1dXH+LhaxWpiCrsNjV74Bw5+kPbhEAA2Z1NKiPDk=";
+    hash = "sha256-NaWQK7SkqS3rrGG95dEjq8ptXogYU4bNndoXPU2rXnM=";
   };
 
   patches = [
@@ -41,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # slashes are significant because upstream uses o/$(MODE)/foo.o
   buildFlags = [
-    "o/cosmopolitan.h"
     "o//cosmopolitan.a"
     "o//libc/crt/crt.o"
     "o//ape/ape.o"
@@ -56,6 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontFixup = true;
 
+  preBuild = ''
+    # Extract cosmocc to the expected location
+    mkdir -p .cosmocc/${bootstrap-version}
+    unzip -qo ${cosmocc-zip} -d .cosmocc/${bootstrap-version}
+  '';
+
   preCheck =
     let
       failingTests = [
@@ -63,8 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
         "test/libc/calls/sched_setscheduler_test.c"
         "test/libc/thread/pthread_create_test.c"
         "test/libc/calls/getgroups_test.c"
-        # fails
-        "test/libc/stdio/posix_spawn_test.c"
+        "test/libc/calls/cachestat_test.c"
+        "test/libc/calls/getprogramexecutablename_test.c"
+        "test/libc/proc/posix_spawn_test.c"
       ];
     in
     lib.concatStringsSep ";\n" (map (t: "rm -v ${t}") failingTests);
@@ -73,8 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/{include,lib}
-    install o/cosmopolitan.h $out/include
-    install o/cosmopolitan.a o/libc/crt/crt.o o/ape/ape.{o,lds} o/ape/ape-no-modify-self.o $out/lib
+    install o//cosmopolitan.a o//libc/crt/crt.o o//ape/ape.{o,lds} o//ape/ape-no-modify-self.o $out/lib
     cp -RT . "$dist"
 
     runHook postInstall
