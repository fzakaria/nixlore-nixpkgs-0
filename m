From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.NetSSLeay: patch for split OpenSSL outputs
Date: Thu, 11 Sep 2025 16:04:28 +0000
Message-ID: <442074.patch.d5658ad35619@nixpkgs.nixlore.dev>
In-Reply-To: <442074@nixpkgs.nixlore.dev>
References: <442074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442074/commits/d5658ad3561955b52ce7e2a584012bb0f60ca672
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper directory currently used was ending up in the run path
of the built library, at least on macOS, leaking the build directory.
---
 .../perl-modules/Net-SSLeay-paths.patch       | 22 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              | 15 +++++++------
 2 files changed, 30 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/perl-modules/Net-SSLeay-paths.patch

diff --git a/pkgs/development/perl-modules/Net-SSLeay-paths.patch b/pkgs/development/perl-modules/Net-SSLeay-paths.patch
new file mode 100644
index 000000000000..8e620a44d34c
--- /dev/null
+++ b/pkgs/development/perl-modules/Net-SSLeay-paths.patch
@@ -0,0 +1,22 @@
+diff --git a/Makefile.PL b/Makefile.PL
+index dc058ff657..dff4cdd7c5 100644
+--- a/Makefile.PL
++++ b/Makefile.PL
+@@ -139,7 +139,7 @@
+ }
+ 
+ sub ssleay {
+-    my $prefix = find_openssl_prefix();
++    my $prefix = '@bin@';
+     my $exec   = find_openssl_exec($prefix);
+     unless (defined $exec && -x $exec) {
+         print <<EOM;
+@@ -198,6 +198,8 @@
+     my ($prefix) = @_;
+ 
+     my $opts = {
++        inc_path   => '@include@/include',
++        lib_paths  => ['@lib@/lib'],
+         lib_links  => [],
+         cccdlflags => '',
+     };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f2c0c80b136e..88d998e4780a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19,6 +19,7 @@
   fetchDebianPatch,
   fetchFromGitHub,
   fetchFromGitLab,
+  replaceVars,
   perl,
   shortenPerlShebang,
   nixosTests,
@@ -26175,18 +26176,18 @@ with self;
       url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.92.tar.gz";
       hash = "sha256-R8LyswDy5xYtcdaZ9jPdajWwYloAy9qMUKwBFEqTlqk=";
     };
+    patches = [
+      (replaceVars ../development/perl-modules/Net-SSLeay-paths.patch {
+        bin = lib.getBin buildPackages.openssl;
+        lib = lib.getLib pkgs.openssl;
+        include = lib.getInclude pkgs.openssl;
+      })
+    ];
     buildInputs = [
       pkgs.openssl
       pkgs.zlib
     ];
     doCheck = false; # Test performs network access.
-    preConfigure = ''
-      mkdir openssl
-      ln -s ${lib.getLib pkgs.openssl}/lib openssl
-      ln -s ${pkgs.openssl.bin}/bin openssl
-      ln -s ${pkgs.openssl.dev}/include openssl
-      export OPENSSL_PREFIX=$(realpath openssl)
-    '';
     meta = {
       description = "Perl bindings for OpenSSL and LibreSSL";
       license = with lib.licenses; [ artistic2 ];
