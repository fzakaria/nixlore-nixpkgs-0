From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixbench: unstable-2023-02-27 -> 6.0.0
Date: Thu, 31 Jul 2025 16:30:22 +0000
Message-ID: <429891.patch.a652c0d9dc46@nixpkgs.nixlore.dev>
In-Reply-To: <429891@nixpkgs.nixlore.dev>
References: <429891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429891/commits/a652c0d9dc4612cbf44124ed9f69fb75d28ae649
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kdlucas/byte-unixbench/releases/tag/v6.0.0
Diff: https://github.com/kdlucas/byte-unixbench/compare/a07fcc03264915c624f0e4818993c5b4df3fa703..v6.0.0
---
 pkgs/by-name/un/unixbench/common.patch | 48 +++++++++++++++++---------
 pkgs/by-name/un/unixbench/package.nix  | 22 +++++++-----
 2 files changed, 44 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/un/unixbench/common.patch b/pkgs/by-name/un/unixbench/common.patch
index 68961cbe2edd..1f6fb6b58446 100644
--- a/pkgs/by-name/un/unixbench/common.patch
+++ b/pkgs/by-name/un/unixbench/common.patch
@@ -1,13 +1,13 @@
 diff --git a/UnixBench/Run b/UnixBench/Run
-index 34d2c72..130b56e 100755
+index 41637be..0b71c0b 100755
 --- a/UnixBench/Run
 +++ b/UnixBench/Run
-@@ -81,23 +81,23 @@ my $longIterCount = 10;
+@@ -86,23 +86,23 @@ my $longIterCount = 10;
  my $shortIterCount = 3;
  
  # C compiler to use in compilation tests.
 -my $cCompiler = 'gcc';
-+my $cCompiler = 'cc -w';
++my $cCompiler = 'cc -w -std=gnu89';
  
  # Establish full paths to directories.  These need to be full pathnames
  # (or do they, any more?).  They can be set in env.
@@ -29,9 +29,9 @@ index 34d2c72..130b56e 100755
 -my $TESTDIR = getDir('UB_TESTDIR', $FindBin::Bin . "/testdir");
 +my $TESTDIR = getDir('UB_TESTDIR', '@out@/share/testdir');
  
- 
- ############################################################################
-@@ -330,19 +330,19 @@ my $testParams = {
+ my $quietMode = 0;
+ my $notQuietMode = 1;
+@@ -339,19 +339,19 @@ my $testParams = {
          "logmsg" => "Shell Scripts (1 concurrent)",
          "cat"    => 'system',
          "prog" => "${BINDIR}/looper",
@@ -54,7 +54,7 @@ index 34d2c72..130b56e 100755
      },
  
      ##########################
-@@ -434,7 +434,7 @@ my $testParams = {
+@@ -443,7 +443,7 @@ my $testParams = {
          "logmsg" => "C Compiler Throughput ($cCompiler)",
          "cat"    => 'misc',
          "prog" => "${BINDIR}/looper",
@@ -63,7 +63,7 @@ index 34d2c72..130b56e 100755
      },
      "arithoh" => {
          "logmsg" => "Arithoh",
-@@ -873,16 +873,6 @@ sub preChecks {
+@@ -1037,16 +1037,6 @@ sub preChecks {
      # Set the language.
      $ENV{'LANG'} = $language;
  
@@ -80,29 +80,43 @@ index 34d2c72..130b56e 100755
      # Create a script to kill this run.
      system("echo \"kill -9 $$\" > \"${TMPDIR}/kill_run\"");
      chmod(0755, $TMPDIR . "/kill_run");
-@@ -923,7 +913,10 @@ sub parseArgs {
+@@ -1089,6 +1079,9 @@ sub parseArgs {
                  $params->{'copies'} = [ ];
              }
              push(@{$params->{'copies'}}, shift(@words));
--        } else {
 +        } elsif ($word eq "--help" || $word eq "-h") {
-+	    print "Run: please see ubench(1) for available options\n";
-+	    exit 0;
-+	}else {
++	        print "Run: please see ubench(1) for available options\n";
++	        exit 0;
+         } else {
              die("Run: unknown option $word\n");
          }
-     }
 diff --git a/UnixBench/pgms/multi.sh b/UnixBench/pgms/multi.sh
-index 72e8716..d2f5f48 100755
+index 72e8716..b5c5847 100755
 --- a/UnixBench/pgms/multi.sh
 +++ b/UnixBench/pgms/multi.sh
-@@ -15,7 +15,8 @@
+@@ -15,8 +15,11 @@
  ###############################################################################
  ID="@(#)multi.sh:3.4 -- 5/15/91 19:30:24";
  instance=1
 -sort_src=sort.src
 +sort_src=$3/sort.src
-+cd $2
  work_factor=${MULTI_SH_WORK_FACTOR:-1}
++
++cd $2
++
  if [ $work_factor -gt 1 ]; then
  	inputs=
+ 	for i in $(seq $work_factor); do inputs="$inputs $sort_src"; done
+diff --git a/UnixBench/src/syscall.c b/UnixBench/src/syscall.c
+index 97a22e8..f0e5fac 100644
+--- a/UnixBench/src/syscall.c
++++ b/UnixBench/src/syscall.c
+@@ -105,7 +105,7 @@ char	*argv[];
+                     fprintf(stderr,"%s: fork failed\n", argv[0]);
+                     exit(1);
+                 } else if (pid == 0) {
+-                    execl("/bin/true", "/bin/true", (char *) 0);
++                    execl("@coreutils@/bin/true", "@coreutils@/bin/true", (char *) 0);
+                     fprintf(stderr,"%s: exec /bin/true failed\n", argv[0]);
+                     exit(1);
+                 } else {
diff --git a/pkgs/by-name/un/unixbench/package.nix b/pkgs/by-name/un/unixbench/package.nix
index 4745e660f8eb..d50553908846 100644
--- a/pkgs/by-name/un/unixbench/package.nix
+++ b/pkgs/by-name/un/unixbench/package.nix
@@ -19,16 +19,15 @@
   withGL ? true,
   withX11perf ? true,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "unixbench";
-  version = "unstable-2023-02-27";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "kdlucas";
     repo = "byte-unixbench";
-    rev = "a07fcc03264915c624f0e4818993c5b4df3fa703";
-    hash = "sha256-gmRWAqE9/HBb0S9rK0DXoaCoiGbtat0gmdeozhbv0NI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GQYejkIf7g2abHafJJQTl0nWqRGsg9VDtYQgyBY/jOg=";
   };
 
   patches = [
@@ -41,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "-Wa,-q" ""
+      --replace-fail "-Wa,-q" ""
+
+    substituteInPlace src/syscall.c \
+      --replace-fail @coreutils@ "${coreutils}"
   '';
 
   nativeBuildInputs = [
@@ -78,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     "GRAPHIC_TESTS=defined"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/{bin,libexec,share}
@@ -89,16 +93,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     substituteInPlace USAGE \
-      --replace 'Run"' 'ubench"' \
-      --replace './Run' 'ubench' \
-      --replace 'Run ' 'ubench '
+      --replace-fail 'Run"' 'ubench"' \
+      --replace-fail './Run' 'ubench' \
+      --replace-fail 'Run ' 'ubench '
     pandoc -f rst -t man USAGE -o ubench.1
     installManPage ubench.1
   '';
 
   preFixup = ''
     substituteInPlace $out/libexec/pgms/multi.sh \
-      --replace '/bin/sh "$' '${runtimeShell} "$'
+      --replace-fail '/bin/sh "$' '${runtimeShell} "$'
 
     substituteInPlace $out/bin/ubench \
       --subst-var out
