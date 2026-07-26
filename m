From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ikiwiki: migrate to by-name
Date: Sun, 26 Jul 2026 06:47:48 +0000
Message-ID: <545862.patch.0699e5aae5b1@nixpkgs.nixlore.dev>
In-Reply-To: <545862@nixpkgs.nixlore.dev>
References: <545862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545862/commits/0699e5aae5b16700358fec4e4dea3b2a67ce454d
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/applications/misc/ikiwiki/default.nix    | 146 ----------------
 .../misc/ikiwiki/remove-markdown-tests.patch  |  35 ----
 pkgs/by-name/ik/ikiwiki/package.nix           | 157 ++++++++++++++++++
 .../ik/ikiwiki/remove-markdown-tests.patch    |  35 ++++
 pkgs/top-level/all-packages.nix               |  11 --
 5 files changed, 192 insertions(+), 192 deletions(-)
 delete mode 100644 pkgs/applications/misc/ikiwiki/default.nix
 delete mode 100644 pkgs/applications/misc/ikiwiki/remove-markdown-tests.patch
 create mode 100644 pkgs/by-name/ik/ikiwiki/package.nix
 create mode 100644 pkgs/by-name/ik/ikiwiki/remove-markdown-tests.patch

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
deleted file mode 100644
index 9a800180fc43..000000000000
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  perlPackages,
-  gettext,
-  makeWrapper,
-  ImageMagick,
-  which,
-  highlight,
-  gitUpdater,
-  gitSupport ? false,
-  git,
-  docutilsSupport ? false,
-  python3,
-  docutils,
-  monotoneSupport ? false,
-  monotone,
-  bazaarSupport ? false,
-  breezy,
-  cvsSupport ? false,
-  cvs,
-  cvsps,
-  subversionSupport ? false,
-  subversion,
-  mercurialSupport ? false,
-  mercurial,
-  extraUtils ? [ ],
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ikiwiki";
-  version = "3.20260201";
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/i/ikiwiki/ikiwiki_${version}.orig.tar.xz";
-    sha256 = "SU+LBc8uJNuN4BsaACNL2U7C7LOEIhMH2R7f1Jjp8I4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    which
-    highlight
-  ]
-  ++ (with perlPackages; [
-    perl
-    TextMarkdown
-    URI
-    HTMLParser
-    HTMLScrubber
-    HTMLTemplate
-    TimeDate
-    gettext
-    DBFile
-    CGISession
-    CGIFormBuilder
-    LocaleGettext
-    RpcXML
-    XMLSimple
-    ImageMagick
-    YAML
-    YAMLLibYAML
-    HTMLTree
-    AuthenPassphrase
-    NetOpenIDConsumer
-    LWPxParanoidAgent
-    CryptSSLeay
-  ])
-  ++ lib.optionals docutilsSupport [
-    (python3.withPackages (pp: with pp; [ pygments ]))
-    docutils
-  ]
-  ++ lib.optionals gitSupport [ git ]
-  ++ lib.optionals monotoneSupport [ monotone ]
-  ++ lib.optionals bazaarSupport [ breezy ]
-  ++ lib.optionals cvsSupport [
-    cvs
-    cvsps
-    perlPackages.Filechdir
-  ]
-  ++ lib.optionals subversionSupport [ subversion ]
-  ++ lib.optionals mercurialSupport [ mercurial ];
-
-  patches = [
-    # A few markdown tests fail, but this is expected when using Text::Markdown
-    # instead of Text::Markdown::Discount.
-    ./remove-markdown-tests.patch
-  ];
-
-  postPatch = ''
-    sed -i s@/usr/bin/perl@${perlPackages.perl}/bin/perl@ pm_filter mdwn2man
-    sed -i s@/etc/ikiwiki@$out/etc@ Makefile.PL
-    sed -i /ENV{PATH}/d ikiwiki.in
-    # State the gcc dependency, and make the cgi use our wrapper
-    sed -i -e 's@$0@"'$out/bin/ikiwiki'"@' \
-        -e "s@'cc'@'${stdenv.cc}/bin/gcc'@" IkiWiki/Wrapper.pm
-    # Without patched plugin shebangs, some tests like t/rst.t fail
-    # (with docutilsSupport enabled)
-    patchShebangs plugins/*
-
-    # Creating shared git repo fails when running tests in Nix sandbox.
-    # The error is: "fatal: Could not make /tmp/ikiwiki-test-git.2043/repo/branches/ writable by group".
-    # Hopefully, not many people use `ikiwiki-makerepo` to create locally shared repositories these days.
-    substituteInPlace ikiwiki-makerepo --replace "git --bare init --shared" "git --bare init"
-  '';
-
-  configurePhase = "perl Makefile.PL PREFIX=$out";
-
-  postInstall = ''
-    for a in "$out/bin/"*; do
-      wrapProgram $a --suffix PERL5LIB : $PERL5LIB --prefix PATH : ${perlPackages.perl}/bin:$out/bin \
-      ${lib.optionalString gitSupport "--prefix PATH : ${git}/bin "} \
-      ${lib.optionalString monotoneSupport "--prefix PATH : ${monotone}/bin "} \
-      ${lib.optionalString bazaarSupport "--prefix PATH : ${breezy}/bin "} \
-      ${lib.optionalString cvsSupport "--prefix PATH : ${cvs}/bin "} \
-      ${lib.optionalString cvsSupport "--prefix PATH : ${cvsps}/bin "} \
-      ${lib.optionalString subversionSupport "--prefix PATH : ${subversion.out}/bin "} \
-      ${lib.optionalString mercurialSupport "--prefix PATH : ${mercurial}/bin "} \
-      ${lib.optionalString docutilsSupport ''--prefix PYTHONPATH : "$(toPythonPath ${docutils})" ''} \
-      ${lib.concatMapStrings (x: "--prefix PATH : ${x}/bin ") extraUtils}
-    done
-  '';
-
-  preCheck = ''
-    # Git needs some help figuring this out during test suite run.
-    export EMAIL="nobody@example.org"
-  '';
-
-  checkTarget = "test";
-  doCheck = true;
-
-  passthru.updateScript = gitUpdater {
-    # No nicer place to find latest release.
-    url = "git://git.ikiwiki.info/";
-    allowedVersions = "^[0-9]";
-  };
-
-  meta = {
-    description = "Wiki compiler, storing pages and history in a RCS";
-    homepage = "http://ikiwiki.info/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.wentasah ];
-  };
-}
diff --git a/pkgs/applications/misc/ikiwiki/remove-markdown-tests.patch b/pkgs/applications/misc/ikiwiki/remove-markdown-tests.patch
deleted file mode 100644
index bae63a10bf67..000000000000
--- a/pkgs/applications/misc/ikiwiki/remove-markdown-tests.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/t/mdwn.t b/t/mdwn.t
-index 966aad2..2756173 100755
---- a/t/mdwn.t
-+++ b/t/mdwn.t
-@@ -22,30 +22,13 @@ foreach my $multimarkdown (qw(1 0)) {
- 		"<p>C. S. Lewis wrote books</p>\n",
- 		"alphalist off by default for multimarkdown = $multimarkdown");
- 
--	like(IkiWiki::htmlize("foo", "foo", "mdwn",
--		"This works[^1]\n\n[^1]: Sometimes it doesn't.\n"),
--		qr{<p>This works.*fnref:1.*},
--		"footnotes on by default for multimarkdown = $multimarkdown");
--
- 	$config{mdwn_footnotes} = 0;
- 	unlike(IkiWiki::htmlize("foo", "foo", "mdwn",
- 		"An unusual link label: [^1]\n\n[^1]: http://example.com/\n"),
- 		qr{<p>An unusual link label: .*fnref:1.*},
- 		"footnotes can be disabled for multimarkdown = $multimarkdown");
--
--	$config{mdwn_footnotes} = 1;
--	like(IkiWiki::htmlize("foo", "foo", "mdwn",
--		"This works[^1]\n\n[^1]: Sometimes it doesn't.\n"),
--		qr{<p>This works.*fnref:1.*},
--		"footnotes can be enabled for multimarkdown = $multimarkdown");
- }
- 
--$config{mdwn_alpha_lists} = 1;
--like(IkiWiki::htmlize("foo", "foo", "mdwn",
--	"A. One\n".
--	"B. Two\n"),
--	qr{<ol\W}, "alphalist can be enabled");
--
- $config{mdwn_alpha_lists} = 0;
- like(IkiWiki::htmlize("foo", "foo", "mdwn",
- 	"A. One\n".
diff --git a/pkgs/by-name/ik/ikiwiki/package.nix b/pkgs/by-name/ik/ikiwiki/package.nix
new file mode 100644
index 000000000000..b4500a1ddf47
--- /dev/null
+++ b/pkgs/by-name/ik/ikiwiki/package.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkgs,
+  perlPackages,
+  imagemagickBig,
+  gettext,
+  makeWrapper,
+  which,
+  highlight,
+  gitUpdater,
+  gitSupport ? false,
+  git,
+  docutilsSupport ? false,
+  python3,
+  docutils,
+  monotoneSupport ? false,
+  monotone,
+  bazaarSupport ? false,
+  breezy,
+  cvsSupport ? false,
+  cvs,
+  cvsps,
+  subversionSupport ? false,
+  subversion,
+  mercurialSupport ? false,
+  mercurial,
+  extraUtils ? [ ],
+}:
+
+let
+  # Build the Image::Magick perl module against imagemagickBig instead of the default imagemagick.
+  ImageMagick =
+    (perlPackages.override {
+      pkgs = pkgs // {
+        imagemagick = imagemagickBig;
+      };
+    }).ImageMagick;
+in
+
+stdenv.mkDerivation rec {
+  pname = "ikiwiki";
+  version = "3.20260201";
+
+  src = fetchurl {
+    url = "mirror://debian/pool/main/i/ikiwiki/ikiwiki_${version}.orig.tar.xz";
+    sha256 = "SU+LBc8uJNuN4BsaACNL2U7C7LOEIhMH2R7f1Jjp8I4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    which
+    highlight
+  ]
+  ++ (with perlPackages; [
+    perl
+    TextMarkdown
+    URI
+    HTMLParser
+    HTMLScrubber
+    HTMLTemplate
+    TimeDate
+    gettext
+    DBFile
+    CGISession
+    CGIFormBuilder
+    LocaleGettext
+    RpcXML
+    XMLSimple
+    ImageMagick
+    YAML
+    YAMLLibYAML
+    HTMLTree
+    AuthenPassphrase
+    NetOpenIDConsumer
+    LWPxParanoidAgent
+    CryptSSLeay
+  ])
+  ++ lib.optionals docutilsSupport [
+    (python3.withPackages (pp: with pp; [ pygments ]))
+    docutils
+  ]
+  ++ lib.optionals gitSupport [ git ]
+  ++ lib.optionals monotoneSupport [ monotone ]
+  ++ lib.optionals bazaarSupport [ breezy ]
+  ++ lib.optionals cvsSupport [
+    cvs
+    cvsps
+    perlPackages.Filechdir
+  ]
+  ++ lib.optionals subversionSupport [ subversion ]
+  ++ lib.optionals mercurialSupport [ mercurial ];
+
+  patches = [
+    # A few markdown tests fail, but this is expected when using Text::Markdown
+    # instead of Text::Markdown::Discount.
+    ./remove-markdown-tests.patch
+  ];
+
+  postPatch = ''
+    sed -i s@/usr/bin/perl@${perlPackages.perl}/bin/perl@ pm_filter mdwn2man
+    sed -i s@/etc/ikiwiki@$out/etc@ Makefile.PL
+    sed -i /ENV{PATH}/d ikiwiki.in
+    # State the gcc dependency, and make the cgi use our wrapper
+    sed -i -e 's@$0@"'$out/bin/ikiwiki'"@' \
+        -e "s@'cc'@'${stdenv.cc}/bin/gcc'@" IkiWiki/Wrapper.pm
+    # Without patched plugin shebangs, some tests like t/rst.t fail
+    # (with docutilsSupport enabled)
+    patchShebangs plugins/*
+
+    # Creating shared git repo fails when running tests in Nix sandbox.
+    # The error is: "fatal: Could not make /tmp/ikiwiki-test-git.2043/repo/branches/ writable by group".
+    # Hopefully, not many people use `ikiwiki-makerepo` to create locally shared repositories these days.
+    substituteInPlace ikiwiki-makerepo --replace "git --bare init --shared" "git --bare init"
+  '';
+
+  configurePhase = "perl Makefile.PL PREFIX=$out";
+
+  postInstall = ''
+    for a in "$out/bin/"*; do
+      wrapProgram $a --suffix PERL5LIB : $PERL5LIB --prefix PATH : ${perlPackages.perl}/bin:$out/bin \
+      ${lib.optionalString gitSupport "--prefix PATH : ${git}/bin "} \
+      ${lib.optionalString monotoneSupport "--prefix PATH : ${monotone}/bin "} \
+      ${lib.optionalString bazaarSupport "--prefix PATH : ${breezy}/bin "} \
+      ${lib.optionalString cvsSupport "--prefix PATH : ${cvs}/bin "} \
+      ${lib.optionalString cvsSupport "--prefix PATH : ${cvsps}/bin "} \
+      ${lib.optionalString subversionSupport "--prefix PATH : ${subversion.out}/bin "} \
+      ${lib.optionalString mercurialSupport "--prefix PATH : ${mercurial}/bin "} \
+      ${lib.optionalString docutilsSupport ''--prefix PYTHONPATH : "$(toPythonPath ${docutils})" ''} \
+      ${lib.concatMapStrings (x: "--prefix PATH : ${x}/bin ") extraUtils}
+    done
+  '';
+
+  preCheck = ''
+    # Git needs some help figuring this out during test suite run.
+    export EMAIL="nobody@example.org"
+  '';
+
+  checkTarget = "test";
+  doCheck = true;
+
+  passthru.updateScript = gitUpdater {
+    # No nicer place to find latest release.
+    url = "git://git.ikiwiki.info/";
+    allowedVersions = "^[0-9]";
+  };
+
+  meta = {
+    description = "Wiki compiler, storing pages and history in a RCS";
+    homepage = "http://ikiwiki.info/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.wentasah ];
+  };
+}
diff --git a/pkgs/by-name/ik/ikiwiki/remove-markdown-tests.patch b/pkgs/by-name/ik/ikiwiki/remove-markdown-tests.patch
new file mode 100644
index 000000000000..bae63a10bf67
--- /dev/null
+++ b/pkgs/by-name/ik/ikiwiki/remove-markdown-tests.patch
@@ -0,0 +1,35 @@
+diff --git a/t/mdwn.t b/t/mdwn.t
+index 966aad2..2756173 100755
+--- a/t/mdwn.t
++++ b/t/mdwn.t
+@@ -22,30 +22,13 @@ foreach my $multimarkdown (qw(1 0)) {
+ 		"<p>C. S. Lewis wrote books</p>\n",
+ 		"alphalist off by default for multimarkdown = $multimarkdown");
+ 
+-	like(IkiWiki::htmlize("foo", "foo", "mdwn",
+-		"This works[^1]\n\n[^1]: Sometimes it doesn't.\n"),
+-		qr{<p>This works.*fnref:1.*},
+-		"footnotes on by default for multimarkdown = $multimarkdown");
+-
+ 	$config{mdwn_footnotes} = 0;
+ 	unlike(IkiWiki::htmlize("foo", "foo", "mdwn",
+ 		"An unusual link label: [^1]\n\n[^1]: http://example.com/\n"),
+ 		qr{<p>An unusual link label: .*fnref:1.*},
+ 		"footnotes can be disabled for multimarkdown = $multimarkdown");
+-
+-	$config{mdwn_footnotes} = 1;
+-	like(IkiWiki::htmlize("foo", "foo", "mdwn",
+-		"This works[^1]\n\n[^1]: Sometimes it doesn't.\n"),
+-		qr{<p>This works.*fnref:1.*},
+-		"footnotes can be enabled for multimarkdown = $multimarkdown");
+ }
+ 
+-$config{mdwn_alpha_lists} = 1;
+-like(IkiWiki::htmlize("foo", "foo", "mdwn",
+-	"A. One\n".
+-	"B. Two\n"),
+-	qr{<ol\W}, "alphalist can be enabled");
+-
+ $config{mdwn_alpha_lists} = 0;
+ like(IkiWiki::htmlize("foo", "foo", "mdwn",
+ 	"A. One\n".
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a552d5bc492e..ad00477218f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8859,17 +8859,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  ikiwiki = callPackage ../applications/misc/ikiwiki {
-    inherit
-      (perlPackages.override {
-        pkgs = pkgs // {
-          imagemagick = imagemagickBig;
-        };
-      })
-      ImageMagick
-      ;
-  };
-
   ikiwiki-full = ikiwiki.override {
     bazaarSupport = false; # tests broken
     cvsSupport = true;
