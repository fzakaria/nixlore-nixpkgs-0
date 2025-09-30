From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] perlPackages.XMLParser: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:20 +0000
Message-ID: <447520.patch.3e0fba414d25@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/3e0fba414d25d1427a78456ebe98af68042f5041
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/cygwin-checklib-fix.patch       | 13 +++++++++++++
 pkgs/top-level/perl-packages.nix                 | 16 ++++++++--------
 2 files changed, 21 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/perl-modules/cygwin-checklib-fix.patch

diff --git a/pkgs/development/perl-modules/cygwin-checklib-fix.patch b/pkgs/development/perl-modules/cygwin-checklib-fix.patch
new file mode 100644
index 000000000000..a14d2f33a519
--- /dev/null
+++ b/pkgs/development/perl-modules/cygwin-checklib-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/inc/Devel/CheckLib.pm b/inc/Devel/CheckLib.pm
+index 36a451a..a7554dc 100644
+--- a/inc/Devel/CheckLib.pm
++++ b/inc/Devel/CheckLib.pm
+@@ -379,7 +379,7 @@ sub _findcc {
+     my @cc = split( /\s+/, $Config{cc} );
+     return ( [ @cc, @ccflags ], \@ldflags ) if -x $cc[0];
+     foreach my $path (@paths) {
+-        my $compiler = File::Spec->catfile( $path, $cc[0] ) . $Config{_exe};
++        my $compiler = File::Spec->catfile( $path, $cc[0] );
+         return ( [ $compiler, @cc[ 1 .. $#cc ], @ccflags ], \@ldflags )
+           if -x $compiler;
+     }
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0110bcdeb1b1..14a176e0eb0f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38666,18 +38666,18 @@ with self;
       url = "mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-2.46.tar.gz";
       hash = "sha256-0zEzJJHFHMz7TLlP/ET5zXM3jmGEmNSjffngQ2YcUV0=";
     };
-    patches = [ ../development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch ];
-    postPatch =
-      lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-        substituteInPlace Expat/Makefile.PL --replace 'use English;' '#'
-      ''
-      + lib.optionalString stdenv.hostPlatform.isCygwin ''
-        sed -i -e "s@my \$compiler = File::Spec->catfile(\$path, \$cc\[0\]) \. \$Config{_exe};@my \$compiler = File::Spec->catfile(\$path, \$cc\[0\]) \. (\$^O eq 'cygwin' ? \"\" : \$Config{_exe});@" inc/Devel/CheckLib.pm
-      '';
+    patches = [
+      ../development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
+    ]
+    ++ lib.optional stdenv.buildPlatform.isCygwin ../development/perl-modules/cygwin-checklib-fix.patch;
+    postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+      substituteInPlace Expat/Makefile.PL --replace 'use English;' '#'
+    '';
     makeMakerFlags = [
       "EXPATLIBPATH=${pkgs.expat.out}/lib"
       "EXPATINCPATH=${pkgs.expat.dev}/include"
     ];
+    buildInputs = lib.optional stdenv.hostPlatform.isCygwin pkgs.expat;
     propagatedBuildInputs = [ LWP ];
     meta = {
       description = "Perl module for parsing XML documents";
