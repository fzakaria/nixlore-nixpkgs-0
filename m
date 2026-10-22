From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: remove redundant strictDeps / structuredAttrs for Perl packages
Date: Thu, 22 Oct 2026 09:40:15 +0000
Message-ID: <577260.patch.77cb90399295@nixpkgs.nixlore.dev>
In-Reply-To: <577260@nixpkgs.nixlore.dev>
References: <577260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577260/commits/77cb90399295ba4503bdbb80a91c3184badc531a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awstats/package.nix           |  4 --
 pkgs/by-name/cl/clamtk/package.nix            |  4 --
 pkgs/by-name/co/convos/package.nix            |  4 --
 pkgs/by-name/co/cope/package.nix              |  4 --
 pkgs/by-name/dd/ddclient/package.nix          |  4 --
 pkgs/by-name/fb/fbmenugen/package.nix         |  4 --
 pkgs/by-name/fe/feedgnuplot/package.nix       |  4 --
 .../by-name/fo/foomatic-db-engine/package.nix |  3 -
 .../by-name/oc/ocsinventory-agent/package.nix |  2 -
 pkgs/by-name/pg/pgformatter/package.nix       |  3 -
 pkgs/by-name/re/rex/package.nix               |  4 --
 pkgs/by-name/sp/spamassassin/package.nix      |  4 --
 .../perl-modules/Percona-Toolkit/default.nix  |  4 --
 .../development/perl-modules/Po4a/default.nix |  2 -
 .../strip-nondeterminism/default.nix          |  1 -
 pkgs/top-level/perl-packages.nix              | 55 -------------------
 16 files changed, 106 deletions(-)

diff --git a/pkgs/by-name/aw/awstats/package.nix b/pkgs/by-name/aw/awstats/package.nix
index 6788ae22ee3b..4bf1dd760b5a 100644
--- a/pkgs/by-name/aw/awstats/package.nix
+++ b/pkgs/by-name/aw/awstats/package.nix
@@ -32,8 +32,6 @@ perlPackages.buildPerlPackage rec {
     TryTiny
   ];
 
-  strictDeps = true;
-
   preConfigure = ''
     touch Makefile.PL
     patchShebangs .
@@ -71,8 +69,6 @@ perlPackages.buildPerlPackage rec {
     runHook postInstall
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     changelog = "https://www.awstats.org/docs/awstats_changelog.txt";
     description = "Real-time logfile analyzer to get advanced statistics";
diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
index c9b3d6b39e46..1354add48dde 100644
--- a/pkgs/by-name/cl/clamtk/package.nix
+++ b/pkgs/by-name/cl/clamtk/package.nix
@@ -37,8 +37,6 @@ perlPackages.buildPerlPackage rec {
     Gtk3
   ];
 
-  strictDeps = true;
-
   preConfigure = "touch Makefile.PL";
   # no tests implemented
   doCheck = false;
@@ -83,8 +81,6 @@ perlPackages.buildPerlPackage rec {
     )
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     description = ''
       Easy to use, lightweight front-end for ClamAV (Clam Antivirus).
diff --git a/pkgs/by-name/co/convos/package.nix b/pkgs/by-name/co/convos/package.nix
index c440cfaa6e21..cab0911dfde3 100644
--- a/pkgs/by-name/co/convos/package.nix
+++ b/pkgs/by-name/co/convos/package.nix
@@ -52,8 +52,6 @@ perlPackages.buildPerlPackage rec {
 
   nativeCheckInputs = [ openssl ] ++ (with perlPackages; [ TestDeep ]);
 
-  strictDeps = true;
-
   postPatch = ''
     patchShebangs script/convos
   '';
@@ -116,8 +114,6 @@ perlPackages.buildPerlPackage rec {
 
   passthru.tests = nixosTests.convos;
 
-  __structuredAttrs = true;
-
   meta = {
     homepage = "https://convos.chat";
     description = "IRC browser client";
diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index 97681bcd84a5..af51c84925a9 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -37,8 +37,6 @@ perlPackages.buildPerlPackage {
     RegexpIPv6
   ]);
 
-  strictDeps = true;
-
   postInstall =
     let
       perlDeps = with perlPackages; [
@@ -71,8 +69,6 @@ perlPackages.buildPerlPackage {
       cp -f $src/new-cope $out/libexec/cope
     '';
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Colourful wrapper for terminal programs";
     homepage = "https://github.com/deftdawg/cope";
diff --git a/pkgs/by-name/dd/ddclient/package.nix b/pkgs/by-name/dd/ddclient/package.nix
index c180d68b65aa..04d91deec5ad 100644
--- a/pkgs/by-name/dd/ddclient/package.nix
+++ b/pkgs/by-name/dd/ddclient/package.nix
@@ -36,8 +36,6 @@ perlPackages.buildPerlPackage rec {
     myPerl
   ];
 
-  strictDeps = true;
-
   # Prevent ddclient from picking up build time perl which is implicitly added
   # by buildPerlPackage.
   configureFlags = [
@@ -56,8 +54,6 @@ perlPackages.buildPerlPackage rec {
   # TODO: run upstream tests
   doCheck = false;
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Client for updating dynamic DNS service entries";
     homepage = "https://ddclient.net/";
diff --git a/pkgs/by-name/fb/fbmenugen/package.nix b/pkgs/by-name/fb/fbmenugen/package.nix
index e52fa66d912e..9d9fe7d7b1a5 100644
--- a/pkgs/by-name/fb/fbmenugen/package.nix
+++ b/pkgs/by-name/fb/fbmenugen/package.nix
@@ -49,8 +49,6 @@ perlPackages.buildPerlPackage rec {
     xmessage
   ];
 
-  strictDeps = true;
-
   dontConfigure = true;
 
   dontBuild = true;
@@ -72,8 +70,6 @@ perlPackages.buildPerlPackage rec {
 
   passthru.updateScript = gitUpdater { };
 
-  __structuredAttrs = true;
-
   meta = {
     homepage = "https://github.com/trizen/fbmenugen";
     description = "Simple menu generator for the Fluxbox Window Manager";
diff --git a/pkgs/by-name/fe/feedgnuplot/package.nix b/pkgs/by-name/fe/feedgnuplot/package.nix
index 276f5090054f..4062d83431e7 100644
--- a/pkgs/by-name/fe/feedgnuplot/package.nix
+++ b/pkgs/by-name/fe/feedgnuplot/package.nix
@@ -46,8 +46,6 @@ perlPackages.buildPerlPackage rec {
     StringShellQuote
   ]);
 
-  strictDeps = true;
-
   # Fontconfig error: Cannot load default config file
   env.FONTCONFIG_FILE = fontsConf;
 
@@ -70,8 +68,6 @@ perlPackages.buildPerlPackage rec {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  __structuredAttrs = true;
-
   meta = {
     description = "General purpose pipe-oriented plotting tool";
     homepage = "https://github.com/dkogan/feedgnuplot/";
diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index 3367f8c82ed6..f2868e5431a1 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -31,9 +31,6 @@ perlPackages.buildPerlPackage rec {
 
   outputs = [ "out" ];
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   propagatedBuildInputs = [
     perlPackages.Clone
     perlPackages.DBI
diff --git a/pkgs/by-name/oc/ocsinventory-agent/package.nix b/pkgs/by-name/oc/ocsinventory-agent/package.nix
index a6550d81e112..8e5079c3ff97 100644
--- a/pkgs/by-name/oc/ocsinventory-agent/package.nix
+++ b/pkgs/by-name/oc/ocsinventory-agent/package.nix
@@ -32,8 +32,6 @@ perlPackages.buildPerlPackage rec {
     hash = "sha256-BIR93ABiE3wzuw9Q0fZMm7ClKyDmsxE+UcPTYd6P7No=";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs =
diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index f6e79d10366f..51bd9cc3b102 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -17,9 +17,6 @@ perlPackages.buildPerlPackage rec {
     hash = "sha256-ibWRkQlKKOvmqEdl1gVaZmE7bsyA9Mmo234LBTGEHa8=";
   };
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   outputs = [ "out" ];
 
   makeMakerFlags = [ "INSTALLDIRS=vendor" ];
diff --git a/pkgs/by-name/re/rex/package.nix b/pkgs/by-name/re/rex/package.nix
index 8a700adb1ae3..44832c094c34 100644
--- a/pkgs/by-name/re/rex/package.nix
+++ b/pkgs/by-name/re/rex/package.nix
@@ -87,8 +87,6 @@ perlPackages.buildPerlPackage rec {
     which
   ];
 
-  strictDeps = true;
-
   outputs = [ "out" ];
 
   postPatch = ''
@@ -104,8 +102,6 @@ perlPackages.buildPerlPackage rec {
     installShellCompletion --name rex --bash ./share/rex-tab-completion.bash
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     homepage = "https://www.rexify.org";
     description = "Friendly automation framework";
diff --git a/pkgs/by-name/sp/spamassassin/package.nix b/pkgs/by-name/sp/spamassassin/package.nix
index 9ceaf91b18e6..4f3d2d4d4b17 100644
--- a/pkgs/by-name/sp/spamassassin/package.nix
+++ b/pkgs/by-name/sp/spamassassin/package.nix
@@ -67,8 +67,6 @@ perlPackages.buildPerlPackage rec {
       openssl
     ];
 
-  strictDeps = true;
-
   makeFlags = [
     "PERL_BIN=${perlPackages.perl}/bin/perl"
     "ENABLE_SSL=yes"
@@ -142,8 +140,6 @@ perlPackages.buildPerlPackage rec {
     done
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     homepage = "https://spamassassin.apache.org/";
     description = "Open-Source Spam Filter";
diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index d90662bab8f3..8d59f48522ee 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -51,8 +51,6 @@ buildPerlPackage {
     TermReadKey
   ];
 
-  strictDeps = true;
-
   postPatch = ''
     cp -r --reflink=auto ${goDeps} vendor
     chmod -R u+rw vendor
@@ -64,8 +62,6 @@ buildPerlPackage {
     export HOME=$TMPDIR
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Collection of advanced command-line tools to perform a variety of MySQL and system tasks";
     homepage = "https://www.percona.com/software/database-tools/percona-toolkit";
diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 79315098aea6..492fe4f6ff0e 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -42,8 +42,6 @@ buildPerlPackage rec {
     ./gettext-1.0-msginit-compat.patch
   ];
 
-  strictDeps = true;
-
   nativeBuildInputs =
     # the tests for the tex-format use kpsewhich -- texlive's file finding utility.
     # We don't want to depend on texlive here, so we replace it with a minimal
diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
index 684c1e53ae38..5d5f08540e4c 100644
--- a/pkgs/development/perl-modules/strip-nondeterminism/default.nix
+++ b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
@@ -27,7 +27,6 @@ buildPerlPackage rec {
     hash = "sha256-C/812td9BX1YRqFpD9QYgBfzE+biZeAKgxoNcxpb6UU=";
   };
 
-  strictDeps = true;
   buildInputs = [
     ArchiveZip
     ArchiveCpio
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a1192a286034..aaad62554770 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -482,7 +482,6 @@ with self;
       url = "mirror://cpan/authors/id/P/PL/PLICEASE/Alien-Libxml2-0.19.tar.gz";
       hash = "sha256-9KZ0CZu9V0fAw7derYQfOyRJNdnvQro1NoAkvWERdMk=";
     };
-    strictDeps = true;
     nativeBuildInputs = [ pkgs.pkg-config ];
     propagatedBuildInputs = [ AlienBuild ];
     buildInputs = [
@@ -612,8 +611,6 @@ with self;
       ModulePluggable
     ];
     buildInputs = [ LWPProtocolHttps ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Building, finding and using wxWidgets binaries";
       license = with lib.licenses; [
@@ -643,8 +640,6 @@ with self;
       Test2Suite
       URI
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Find or build GNU m4";
       homepage = "https://metacpan.org/pod/Alien::m4";
@@ -1971,8 +1966,6 @@ with self;
       DevelChecklib
       FileWhich
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "XS bindings for Kerberos 5";
       license = with lib.licenses; [
@@ -7787,13 +7780,11 @@ with self;
     nativeCheckInputs = [
       pkgs.openssl # runs openssl executable to get version
     ];
-    strictDeps = true;
     env.NIX_CFLAGS_COMPILE = "-I${pkgs.openssl.dev}/include";
     env.NIX_CFLAGS_LINK = "-L${lib.getLib pkgs.openssl}/lib -lcrypto";
     # Needed on Darwin so Crypt::OpenSSL::Guess does not pick /usr/bin/openssl and mix
     # system libcrypto with the Nix one (perl aborts: "loading libcrypto in an unsafe way").
     env.OPENSSL_PREFIX = pkgs.openssl;
-    __structuredAttrs = true;
     meta = {
       description = "Perl wrapper around OpenSSL's AES library";
       license = with lib.licenses; [
@@ -10084,7 +10075,6 @@ with self;
       TestPod
     ];
     propagatedBuildInputs = [ DBI ];
-    strictDeps = true;
     meta = {
       description = "MariaDB and MySQL driver for the Perl5 Database Interface (DBI)";
       homepage = "https://github.com/gooddata/DBD-MariaDB";
@@ -12356,8 +12346,6 @@ with self;
       url = "mirror://cpan/authors/id/A/AU/AUDREYT/Encode-HanExtra-0.23.tar.gz";
       hash = "sha256-H9SwbK2nCFgAOvFT+UyGOzuV8uPQO6GNBFGoHVHbRDo=";
     };
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Extra sets of Chinese encodings";
       license = lib.licenses.mit;
@@ -12958,8 +12946,6 @@ with self;
     };
     propagatedBuildInputs = [ FileWhich ];
     nativeCheckInputs = [ pkgs.gfortran ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Simple interface to F77 libs";
       license = with lib.licenses; [
@@ -14721,8 +14707,6 @@ with self;
     };
     doCheck = false;
     propagatedBuildInputs = [ URI ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Extensions and convenience methods to manage background processes";
       license = with lib.licenses; [
@@ -15366,8 +15350,6 @@ with self;
       MooXHandlesVia
       MooXlate
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     doCheck = false;
     meta = {
       description = "Supply object methods for interacting with GnuPG";
@@ -15415,8 +15397,6 @@ with self;
     nativeCheckInputs = [
       Gtk3
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Perl binding for GooCanvas2 widget using Glib::Object::Introspection";
       license = with lib.licenses; [
@@ -15603,8 +15583,6 @@ with self;
       XMLXPath
     ];
 
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Perl interface to the GraphViz graphing tool";
       license = lib.licenses.artistic2;
@@ -15639,14 +15617,11 @@ with self;
       XMLXPath
       DataSectionSimple
     ];
-    strictDeps = true;
 
     # needed for fontconfig tests
     env.HOME = "/build";
     env.FONTCONFIG_PATH = "${lib.getOutput "out" pkgs.fontconfig}/etc/fonts";
 
-    __structuredAttrs = true;
-
     meta = {
       description = "Perl interface to the GraphViz graphing tool";
       license = lib.licenses.artistic2;
@@ -15777,12 +15752,10 @@ with self;
     checkInputs = [
       pkgs.librsvg
     ];
-    strictDeps = true;
     checkPhase = ''
       ${pkgs.xvfb-run}/bin/xvfb-run -s '-screen 0 800x600x24' \
         make test
     '';
-    __structuredAttrs = true;
     meta = {
       description = "Image viewer widget for Gtk3";
       homepage = "https://github.com/carygravel/gtk3-imageview";
@@ -15802,8 +15775,6 @@ with self;
     };
     propagatedBuildInputs = [ Gtk3 ];
     nativeCheckInputs = [ Gtk3 ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Simple interface to Gtk3's complex MVC list widget";
       homepage = "https://github.com/soig/Gtk3-SimpleList";
@@ -17450,7 +17421,6 @@ with self;
     nativeCheckInputs = [
       pkgs.fontconfig
     ];
-    strictDeps = true;
     makeMakerFlags = [
       "--incpath"
       "${pkgs.libjpeg.dev}/include"
@@ -17461,7 +17431,6 @@ with self;
       "--libpath"
       "${pkgs.libpng.out}/lib"
     ];
-    __structuredAttrs = true;
     meta = {
       changelog = "https://metacpan.org/release/TONYC/Imager-${version}/source/Changes";
       description = "Perl extension for Generating 24 bit Images";
@@ -18468,7 +18437,6 @@ with self;
 
     buildInputs = [ FileWhich ];
     propagatedBuildInputs = [ Inline ];
-    strictDeps = true;
 
     # TODO: upgrade https://github.com/NixOS/nixpkgs/pull/89731
     makeMakerFlags = [ "J2SDK=${pkgs.jdk8}" ];
@@ -18476,8 +18444,6 @@ with self;
     # FIXME: Apparently tests want to access the network.
     doCheck = false;
 
-    __structuredAttrs = true;
-
     meta = {
       description = "Write Perl classes in Java";
       longDescription = ''
@@ -18962,7 +18928,6 @@ with self;
       ExtUtilsXSBuilder
     ];
     propagatedBuildInputs = [ (pkgs.apacheHttpdPackages.mod_perl.override { inherit perl; }) ];
-    strictDeps = true;
     # Avoid libtool misdetecting gcc as the linker.
     configureFlags = [ "LD=ld" ];
     makeMakerFlags = [
@@ -19008,7 +18973,6 @@ with self;
     doCheck = false; # test would need to start apache httpd
     # Apache::Test resolves localhost while generating glue/perl (Makefile.PL / t/TEST).
     __darwinAllowLocalNetworking = true;
-    __structuredAttrs = true;
     meta = {
       description = "Wrapper for libapreq2's module/handle API";
       license = lib.licenses.asl20;
@@ -19639,7 +19603,6 @@ with self;
   LocaleGettext = buildPerlPackage {
     pname = "gettext";
     version = "1.07";
-    strictDeps = true;
     buildInputs = [ pkgs.gettext ];
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PV/PVANDRY/gettext-1.07.tar.gz";
@@ -21283,8 +21246,6 @@ with self;
     patches = lib.optionals stdenv.hostPlatform.isDarwin [
       ../development/perl-modules/Math-Pari-darwin-callback-abi.patch
     ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Perl interface to PARI";
       license = with lib.licenses; [
@@ -22912,8 +22873,6 @@ with self;
       hash = "sha256-DTimWxenrFGI1zh8/+f6oSY4Rw3JNxYevz2kh7fR+Dw=";
     };
     nativeBuildInputs = [ pkgs.unzip ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Handle versions of loaded modules with flexible result interface";
       license = with lib.licenses; [
@@ -22963,11 +22922,9 @@ with self;
 
     makeMakerFlags = [ "MP_AP_DESTDIR=$out" ];
     nativeBuildInputs = [ pkgs.apacheHttpd ];
-    strictDeps = true;
     doCheck = false; # would try to start Apache HTTP server
     passthru.tests = nixosTests.mod_perl;
     __darwinAllowLocalNetworking = true;
-    __structuredAttrs = true;
     meta = {
       description = "Embed a Perl interpreter in the Apache/2.x HTTP server";
       license = lib.licenses.asl20;
@@ -25054,7 +25011,6 @@ with self;
       hash = "sha256-UDhQk6owAFa8Jiu2pACpbiGVl3wcXh6/FaXgdak3e4Y=";
     };
     nativeBuildInputs = [ pkgs.unzip ];
-    strictDeps = true;
 
     postPatch = ''
       substituteInPlace Makefile.PL --replace "'PL_FILES'" "#'PL_FILES'"
@@ -25063,7 +25019,6 @@ with self;
       perl data_pod.PL PERL5LIB:$PERL5LIB
     '';
     outputs = [ "out" ];
-    __structuredAttrs = true;
     meta = {
       description = "Module for reading tags of MP3 audio files";
       license = lib.licenses.artistic1;
@@ -25764,9 +25719,7 @@ with self;
     nativeCheckInputs = [
       pkgs.cups
     ];
-    strictDeps = true;
     env.NIX_CFLAGS_LINK = "-L${lib.getLib pkgs.cups}/lib -lcups";
-    __structuredAttrs = true;
     meta = {
       description = "Common Unix Printing System Interface";
       homepage = "https://github.com/niner/perl-Net-CUPS";
@@ -38460,9 +38413,7 @@ with self;
       ];
     env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-return-type";
     nativeBuildInputs = [ pkgs.curl ];
-    strictDeps = true;
     doCheck = false; # performs network access
-    __structuredAttrs = true;
     meta = {
       description = "Perl extension interface for libcurl";
       license = lib.licenses.mit;
@@ -38728,13 +38679,11 @@ with self;
       pkgs.libGLU
       Wx
     ];
-    strictDeps = true;
     # Build system attempts to compile c++ files with clang.
     preConfigure = ''
       export CC=$CXX
     '';
     doCheck = false;
-    __structuredAttrs = true;
     meta = {
       description = "wxPerl demo helper for Wx::GLCanvas";
       license = with lib.licenses; [
@@ -38881,8 +38830,6 @@ with self;
       hash = "sha256-5yhGSIDLtMHz/XceCQOoUmzWV7OUuzchYDUkXPHihu4=";
     };
     nativeBuildInputs = [ pkgs.libxml2 ];
-    strictDeps = true;
-    __structuredAttrs = true;
     meta = {
       description = "Perl extension for inclusive (1.0 and 1.1) and exclusive canonicalization of XML using libxml2";
       license = with lib.licenses; [
@@ -38901,7 +38848,6 @@ with self;
       hash = "sha256-o4zHukGIzAvSfcc2nwOQZ3IEcIehxU8bkzVdXpEDwwQ=";
     };
     nativeBuildInputs = [ pkgs.xapian ];
-    strictDeps = true;
     preConfigure = ''
       # FIXME: doesn't work for cross
       export PERL_LIB="$out/lib/perl5/site_perl/${perl.version}"
@@ -38916,7 +38862,6 @@ with self;
     checkPhase = null;
     checkTarget = "check";
     installPhase = null;
-    __structuredAttrs = true;
     meta = {
       description = "Bindings allowing Xapian to be used from Perl";
       homepage = "https://xapian.org";
