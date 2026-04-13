From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {ikwiki,ikiwiki-full,imagemagick_light}: migrate to by-name
Date: Mon, 13 Apr 2026 18:10:33 +0000
Message-ID: <509652.patch.35ee7c6c641b@nixpkgs.nixlore.dev>
In-Reply-To: <509652@nixpkgs.nixlore.dev>
References: <509652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509652/commits/35ee7c6c641b93a25a52e6d9d58f24c4f1914c30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ikiwiki/default.nix    | 145 -----------------
 .../misc/ikiwiki/remove-markdown-tests.patch  |  35 ----
 pkgs/by-name/ik/ikiwiki-full/package.nix      |  17 ++
 pkgs/by-name/ik/ikiwiki/package.nix           | 152 ++++++++++++++++++
 .../ik/ikiwiki/remove-markdown-tests.patch    |  35 ++++
 pkgs/by-name/im/imagemagick_light/package.nix |  36 +++++
 pkgs/top-level/all-packages.nix               |  46 ------
 7 files changed, 240 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/applications/misc/ikiwiki/default.nix
 delete mode 100644 pkgs/applications/misc/ikiwiki/remove-markdown-tests.patch
 create mode 100644 pkgs/by-name/ik/ikiwiki-full/package.nix
 create mode 100644 pkgs/by-name/ik/ikiwiki/package.nix
 create mode 100644 pkgs/by-name/ik/ikiwiki/remove-markdown-tests.patch
 create mode 100644 pkgs/by-name/im/imagemagick_light/package.nix

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
deleted file mode 100644
index 873074ca711a..000000000000
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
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
-  version = "3.20200202.3";
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/i/ikiwiki/ikiwiki_${version}.orig.tar.xz";
-    sha256 = "0skrc8r4wh4mjfgw1c94awr5sacfb9nfsbm4frikanc9xsy16ksr";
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
-
-    (fetchpatch {
-      name = "Catch-up-to-highlight-4.0-API-change";
-      url = "http://source.ikiwiki.branchable.com/?p=source.git;a=patch;h=9ea3f9dfe7c0341f4e002b48728b8139293e19d0";
-      sha256 = "16s4wvsfclx0a5cm2awr69dvw2vsi8lpm0d7kyl5w0kjlmzfc7h9";
-    })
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
diff --git a/pkgs/by-name/ik/ikiwiki-full/package.nix b/pkgs/by-name/ik/ikiwiki-full/package.nix
new file mode 100644
index 000000000000..ce782cba46ba
--- /dev/null
+++ b/pkgs/by-name/ik/ikiwiki-full/package.nix
@@ -0,0 +1,17 @@
+{
+  ikiwiki,
+  ...
+}@args:
+
+ikiwiki.override (
+  {
+    bazaarSupport = false; # tests broken
+    cvsSupport = true;
+    docutilsSupport = true;
+    gitSupport = true;
+    mercurialSupport = true;
+    monotoneSupport = true;
+    subversionSupport = true;
+  }
+  // removeAttrs args [ "ikiwiki" ]
+)
diff --git a/pkgs/by-name/ik/ikiwiki/package.nix b/pkgs/by-name/ik/ikiwiki/package.nix
new file mode 100644
index 000000000000..1b69f8eca9c9
--- /dev/null
+++ b/pkgs/by-name/ik/ikiwiki/package.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  perlPackages,
+  gettext,
+  makeWrapper,
+  pkgs,
+  ImageMagick ?
+    (perlPackages.override {
+      pkgs = pkgs // {
+        imagemagick = imagemagickBig;
+      };
+    }).ImageMagick,
+  imagemagickBig,
+  which,
+  highlight,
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
+stdenv.mkDerivation rec {
+  pname = "ikiwiki";
+  version = "3.20200202.3";
+
+  src = fetchurl {
+    url = "mirror://debian/pool/main/i/ikiwiki/ikiwiki_${version}.orig.tar.xz";
+    sha256 = "0skrc8r4wh4mjfgw1c94awr5sacfb9nfsbm4frikanc9xsy16ksr";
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
+
+    (fetchpatch {
+      name = "Catch-up-to-highlight-4.0-API-change";
+      url = "http://source.ikiwiki.branchable.com/?p=source.git;a=patch;h=9ea3f9dfe7c0341f4e002b48728b8139293e19d0";
+      sha256 = "16s4wvsfclx0a5cm2awr69dvw2vsi8lpm0d7kyl5w0kjlmzfc7h9";
+    })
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
diff --git a/pkgs/by-name/im/imagemagick_light/package.nix b/pkgs/by-name/im/imagemagick_light/package.nix
new file mode 100644
index 000000000000..c98ab19c0622
--- /dev/null
+++ b/pkgs/by-name/im/imagemagick_light/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  imagemagick,
+  ...
+}@args:
+
+lib.lowPrio (
+  imagemagick.override (
+    {
+      bzip2Support = false;
+      zlibSupport = false;
+      libX11Support = false;
+      libXtSupport = false;
+      fontconfigSupport = false;
+      freetypeSupport = false;
+      libraqmSupport = false;
+      libjpegSupport = false;
+      djvulibreSupport = false;
+      lcms2Support = false;
+      openexrSupport = false;
+      libjxlSupport = false;
+      libpngSupport = false;
+      liblqr1Support = false;
+      librsvgSupport = false;
+      libtiffSupport = false;
+      libxml2Support = false;
+      openjpegSupport = false;
+      libwebpSupport = false;
+      libheifSupport = false;
+    }
+    // removeAttrs args [
+      "imagemagick"
+      "lib"
+    ]
+  )
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cf445b2d6b4..18454223fc93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9674,56 +9674,10 @@ with pkgs;
 
   wmfocus = callPackage ../applications/window-managers/i3/wmfocus.nix { };
 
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
-  ikiwiki-full = ikiwiki.override {
-    bazaarSupport = false; # tests broken
-    cvsSupport = true;
-    docutilsSupport = true;
-    gitSupport = true;
-    mercurialSupport = true;
-    monotoneSupport = true;
-    subversionSupport = true;
-  };
-
   avalonia-ilspy = callPackage ../applications/misc/avalonia-ilspy {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  imagemagick_light = lowPrio (
-    imagemagick.override {
-      bzip2Support = false;
-      zlibSupport = false;
-      libX11Support = false;
-      libXtSupport = false;
-      fontconfigSupport = false;
-      freetypeSupport = false;
-      libraqmSupport = false;
-      libjpegSupport = false;
-      djvulibreSupport = false;
-      lcms2Support = false;
-      openexrSupport = false;
-      libjxlSupport = false;
-      libpngSupport = false;
-      liblqr1Support = false;
-      librsvgSupport = false;
-      libtiffSupport = false;
-      libxml2Support = false;
-      openjpegSupport = false;
-      libwebpSupport = false;
-      libheifSupport = false;
-    }
-  );
-
   imagemagickBig = lowPrio (
     imagemagick.override {
       ghostscriptSupport = true;
