From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Sun, 14 Sep 2025 18:04:34 +0000
Message-ID: <442969.patch.192caeb4d0b3@nixpkgs.nixlore.dev>
In-Reply-To: <442969@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969/commits/192caeb4d0b3ed00f5e2356b7293f9dc64f82a99
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable tests that fail on Rosetta, preventing Hydra from building
binaries for x86_64-darwin.
---
 .../disable-stackoverflow-tests.patch          | 18 ++++++++++++++++++
 pkgs/by-name/li/libsigsegv/package.nix         | 14 ++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/libsigsegv/disable-stackoverflow-tests.patch

diff --git a/pkgs/by-name/li/libsigsegv/disable-stackoverflow-tests.patch b/pkgs/by-name/li/libsigsegv/disable-stackoverflow-tests.patch
new file mode 100644
index 000000000000..5d999d8f442b
--- /dev/null
+++ b/pkgs/by-name/li/libsigsegv/disable-stackoverflow-tests.patch
@@ -0,0 +1,18 @@
+--- a/tests/Makefile.in
++++ b/tests/Makefile.in
+@@ -92,13 +92,11 @@
+ host_triplet = @host@
+ TESTS = test-catch-segv1$(EXEEXT) test-catch-segv2$(EXEEXT) \
+ 	test-segv-dispatcher1$(EXEEXT) \
+-	test-catch-stackoverflow1$(EXEEXT) \
+-	test-catch-stackoverflow2$(EXEEXT) $(am__EXEEXT_1) \
++	$(am__EXEEXT_1) \
+ 	$(am__EXEEXT_2)
+ noinst_PROGRAMS = test-catch-segv1$(EXEEXT) test-catch-segv2$(EXEEXT) \
+ 	test-segv-dispatcher1$(EXEEXT) \
+-	test-catch-stackoverflow1$(EXEEXT) \
+-	test-catch-stackoverflow2$(EXEEXT) $(am__EXEEXT_1) \
++	$(am__EXEEXT_1) \
+ 	$(am__EXEEXT_2)
+ @CYGWIN_TRUE@am__append_1 = cygwin1
+ @CYGWIN_TRUE@am__append_2 = cygwin1
diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix
index cd6284d4a549..97bfe07fb31f 100644
--- a/pkgs/by-name/li/libsigsegv/package.nix
+++ b/pkgs/by-name/li/libsigsegv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  sysctl,
   enableSigbusFix ? false, # required by kernels < 3.18.6
 }:
 
@@ -16,6 +17,19 @@ stdenv.mkDerivation rec {
 
   patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else null;
 
+  nativeBuildInputs = lib.optional (
+    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
+  ) sysctl;
+
+  # stackoverflow tests fail on Rosetta, preventing Hydra from building x86_64-darwin binaries
+  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+    onRosetta="$(sysctl -iqn sysctl.proc_translated)"
+    if [[ $onRosetta == 1 ]] ; then
+      echo "building on Rosetta, disable stackoverflow tests"
+      patch -p1 <${./disable-stackoverflow-tests.patch}
+    fi
+  '';
+
   doCheck = true; # not cross;
 
   meta = {
