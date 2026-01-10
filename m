From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xorg: clean up
Date: Sat, 10 Jan 2026 18:52:38 +0000
Message-ID: <478783.patch.3a9967581774@nixpkgs.nixlore.dev>
In-Reply-To: <478783@nixpkgs.nixlore.dev>
References: <478783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478783/commits/3a99675817746938546ebfd106550817601ebc9d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/builder.sh              |  39 -
 pkgs/servers/x11/xorg/default.nix             |  44 +-
 .../x11/xorg/generate-expr-from-tarballs.pl   | 862 ------------------
 pkgs/servers/x11/xorg/overrides.nix           |  75 --
 pkgs/servers/x11/xorg/tarballs.list           |   0
 pkgs/servers/x11/xorg/update.py               | 103 ---
 pkgs/top-level/all-packages.nix               |  27 +-
 7 files changed, 42 insertions(+), 1108 deletions(-)
 delete mode 100644 pkgs/servers/x11/xorg/builder.sh
 delete mode 100755 pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
 delete mode 100644 pkgs/servers/x11/xorg/overrides.nix
 delete mode 100644 pkgs/servers/x11/xorg/tarballs.list
 delete mode 100755 pkgs/servers/x11/xorg/update.py

diff --git a/pkgs/servers/x11/xorg/builder.sh b/pkgs/servers/x11/xorg/builder.sh
deleted file mode 100644
index 99a753301d7e..000000000000
--- a/pkgs/servers/x11/xorg/builder.sh
+++ /dev/null
@@ -1,39 +0,0 @@
-# This is the builder for all X.org components.
-
-# After installation, automatically add all "Requires" fields in the
-# pkgconfig files (*.pc) to the propagated build inputs.
-origPostInstall=$postInstall
-postInstall() {
-    if test -n "$origPostInstall"; then eval "$origPostInstall"; fi
-
-    local r p requires
-    set +o pipefail
-    requires=$(grep "Requires:" ${!outputDev}/lib/pkgconfig/*.pc | \
-        sed "s/Requires://" | sed "s/,/ /g")
-    set -o pipefail
-
-    echo "propagating requisites $requires"
-
-    for r in $requires; do
-        for p in "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"; do
-            if test -e $p/lib/pkgconfig/$r.pc; then
-                echo "  found requisite $r in $p"
-                appendToVar propagatedBuildInputs "$p"
-            fi
-        done
-    done
-}
-
-
-prependToVar installFlags "appdefaultdir=$out/share/X11/app-defaults"
-
-
-if test -n "$x11BuildHook"; then
-    source $x11BuildHook
-fi
-
-
-enableParallelBuilding=1
-enableParallelInstalling=1
-
-genericBuild
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 6ed053db16bc..0c1225237ba7 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1,9 +1,12 @@
-# THIS IS A GENERATED FILE.  DO NOT EDIT!
 {
   lib,
+  config,
+  # keep-sorted start case=no numeric=no block=yes
   appres,
+  automake,
   bdftopcf,
   bitmap,
+  ed,
   editres,
   font-adobe-100dpi,
   font-adobe-75dpi,
@@ -39,10 +42,10 @@
   font-screen-cyrillic,
   font-sony-misc,
   font-sun-misc,
-  fonttosfnt,
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
+  fonttosfnt,
   gccmakedep,
   iceauth,
   ico,
@@ -121,8 +124,8 @@
   xcmsdb,
   xcompmgr,
   xconsole,
-  xcursorgen,
   xcursor-themes,
+  xcursorgen,
   xdm,
   xdpyinfo,
   xdriinfo,
@@ -186,6 +189,7 @@
   xkbprint,
   xkbutils,
   xkeyboard-config,
+  xkeyboard-config_custom,
   xkill,
   xload,
   xlsatoms,
@@ -197,9 +201,9 @@
   xmore,
   xorg-cf-files,
   xorg-docs,
-  xorgproto,
   xorg-server,
   xorg-sgml-doctools,
+  xorgproto,
   xpr,
   xprop,
   xrandr,
@@ -215,11 +219,12 @@
   xwd,
   xwininfo,
   xwud,
+# keep-sorted end
 }:
-
-self: with self; {
-
+_:
+{
   inherit
+    # keep-sorted start case=no numeric=no block=yes
     appres
     bdftopcf
     bitmap
@@ -302,7 +307,10 @@ self: with self; {
     xwd
     xwininfo
     xwud
+    # keep-sorted end
     ;
+
+  # keep-sorted start case=no numeric=no block=yes
   encodings = font-encodings;
   fontadobe100dpi = font-adobe-100dpi;
   fontadobe75dpi = font-adobe-75dpi;
@@ -355,8 +363,8 @@ self: with self; {
   libXdmcp = libxdmcp;
   libXext = libxext;
   libXfixes = libxfixes;
-  libXfont2 = libxfont_2;
   libXfont = libxfont_1;
+  libXfont2 = libxfont_2;
   libXft = libxft;
   libXi = libxi;
   libXinerama = libxinerama;
@@ -375,14 +383,15 @@ self: with self; {
   libXxf86dga = libxxf86dga;
   libXxf86misc = libxxf86misc;
   libXxf86vm = libxxf86vm;
+  mkfontdir = mkfontscale;
   twm = tab-window-manager;
   utilmacros = util-macros;
   xcbproto = xcb-proto;
+  xcbutil = libxcb-util;
   xcbutilcursor = libxcb-cursor;
   xcbutilerrors = libxcb-errors;
   xcbutilimage = libxcb-image;
   xcbutilkeysyms = libxcb-keysyms;
-  xcbutil = libxcb-util;
   xcbutilrenderutil = libxcb-render-util;
   xcbutilwm = libxcb-wm;
   xcursorthemes = xcursor-themes;
@@ -431,9 +440,26 @@ self: with self; {
   xf86videovmware = xf86-video-vmware;
   xf86videovoodoo = xf86-video-voodoo;
   xkeyboardconfig = xkeyboard-config;
+  xkeyboardconfig_custom = xkeyboard-config_custom;
   xorgcffiles = xorg-cf-files;
   xorgdocs = xorg-docs;
   xorgserver = xorg-server;
   xorgsgmldoctools = xorg-sgml-doctools;
+  # keep-sorted end
+}
 
+# deprecate some packages
+// lib.optionalAttrs config.allowAliases {
+  # keep-sorted start case=no numeric=no block=yes
+  fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
+  libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
+  xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
+  xf86videoglint = throw ''
+    The Xorg GLINT/Permedia video driver has been broken since xorg 21.
+    see https://gitlab.freedesktop.org/xorg/driver/xf86-video-glint/-/issues/1''; # added 2025-12-13
+  xf86videonewport = throw "The Xorg Newport video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
+  xf86videotga = throw "The Xorg TGA (aka DEC 21030) video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
+  xf86videowsfb = throw "The Xorg BSD wsdisplay framebuffer video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
+  xtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
+  # keep-sorted end
 }
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
deleted file mode 100755
index 755f489112c5..000000000000
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ /dev/null
@@ -1,862 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure --keep NIX_PATH -i perl -p cacert nix perl
-
-# Usage: manually update tarballs.list then run: ./generate-expr-from-tarballs.pl tarballs.list
-
-use strict;
-use warnings;
-
-use File::Basename;
-use File::Spec::Functions;
-use File::Temp;
-
-
-my %pkgURLs;
-my %pkgHashes;
-my %pkgNames;
-my %pkgVersions;
-my %pkgRequires;
-my %pkgNativeRequires;
-
-my %pcProvides;
-my %pcMap;
-
-my %extraAttrs;
-
-
-my @missingPCs = ("fontconfig", "libdrm", "libXaw", "zlib", "perl", "python3", "mkfontscale", "bdftopcf", "libxslt", "openssl", "gperf", "m4", "libinput", "libevdev", "mtdev", "xorgproto", "cairo", "gettext", "meson", "ninja", "wrapWithXFileSearchPathHook" );
-$pcMap{$_} = $_ foreach @missingPCs;
-$pcMap{"freetype2"} = "freetype";
-$pcMap{"libpng12"} = "libpng";
-$pcMap{"libpng"} = "libpng";
-$pcMap{"dbus-1"} = "dbus";
-$pcMap{"uuid"} = "libuuid";
-$pcMap{"libudev"} = "udev";
-$pcMap{"gl"} = "libGL";
-$pcMap{"GL"} = "libGL";
-$pcMap{"gbm"} = "libgbm";
-$pcMap{"hwdata"} = "hwdata";
-$pcMap{"dmx"} = "libdmx";
-$pcMap{"fontenc"} = "libfontenc";
-$pcMap{"fontutil"} = "fontutil";
-$pcMap{"ice"} = "libICE";
-$pcMap{"libfs"} = "libFS";
-$pcMap{"pciaccess"} = "libpciaccess";
-$pcMap{"pthread-stubs"} = "libpthreadstubs";
-$pcMap{"sm"} = "libSM";
-$pcMap{"x11"} = "libX11";
-$pcMap{"x11-xcb"} = "libX11";
-$pcMap{"xau"} = "libXau";
-$pcMap{"xaw6"} = "libXaw";
-$pcMap{"xaw7"} = "libXaw";
-$pcMap{"xbitmaps"} = "xbitmaps";
-$pcMap{"xcb-atom"} = "xcbutil";
-$pcMap{"xcb-aux"} = "xcbutil";
-$pcMap{"xcb-errors"} = "xcbutilerrors";
-$pcMap{"xcb-event"} = "xcbutil";
-$pcMap{"xcb-ewmh"} = "xcbutilwm";
-$pcMap{"xcb-icccm"} = "xcbutilwm";
-$pcMap{"xcb-image"} = "xcbutilimage";
-$pcMap{"xcb-keysyms"} = "xcbutilkeysyms";
-$pcMap{"xcb-cursor"} = "xcbutilcursor";
-$pcMap{"xcb-proto"} = "xcbproto";
-$pcMap{"xcb-renderutil"} = "xcbutilrenderutil";
-$pcMap{"xcb-util"} = "xcbutil";
-$pcMap{"xcomposite"} = "libXcomposite";
-$pcMap{"xcursor"} = "libXcursor";
-$pcMap{"xdamage"} = "libXdamage";
-$pcMap{"xdmcp"} = "libXdmcp";
-$pcMap{"xext"} = "libXext";
-$pcMap{"xfixes"} = "libXfixes";
-$pcMap{"xfont"} = "libXfont";
-$pcMap{"xfont2"} = "libXfont2";
-$pcMap{"xft"} = "libXft";
-$pcMap{"xi"} = "libXi";
-$pcMap{"xinerama"} = "libXinerama";
-$pcMap{"xkbfile"} = "libxkbfile";
-$pcMap{"xmu"} = "libXmu";
-$pcMap{"xmuu"} = "libXmu";
-$pcMap{"xorg-server"} = "xorgserver";
-$pcMap{"xp"} = "libXp";
-$pcMap{"xpm"} = "libXpm";
-$pcMap{"xpresent"} = "libXpresent";
-$pcMap{"xrandr"} = "libXrandr";
-$pcMap{"xrender"} = "libXrender";
-$pcMap{"xres"} = "libXres";
-$pcMap{"xscrnsaver"} = "libXScrnSaver";
-$pcMap{"xshmfence"} = "libxshmfence";
-$pcMap{"xt"} = "libXt";
-$pcMap{"xtrans"} = "xtrans";
-$pcMap{"xtst"} = "libXtst";
-$pcMap{"xv"} = "libXv";
-$pcMap{"xvmc"} = "libXvMC";
-$pcMap{"xvmc-wrapper"} = "libXvMC";
-$pcMap{"xxf86dga"} = "libXxf86dga";
-$pcMap{"xxf86misc"} = "libXxf86misc";
-$pcMap{"xxf86vm"} = "libXxf86vm";
-$pcMap{"\$PIXMAN"} = "pixman";
-$pcMap{"\$RENDERPROTO"} = "xorgproto";
-$pcMap{"\$DRI3PROTO"} = "xorgproto";
-$pcMap{"\$DRI2PROTO"} = "xorgproto";
-$pcMap{"\${XKBMODULE}"} = "libxkbfile";
-foreach my $mod ("xcb", "xcb-composite", "xcb-damage", "xcb-dpms", "xcb-dri2", "xcb-dri3",
-    "xcb-glx", "xcb-present", "xcb-randr", "xcb-record", "xcb-render", "xcb-res", "xcb-screensaver",
-    "xcb-shape", "xcb-shm", "xcb-sync", "xcb-xf86dri", "xcb-xfixes", "xcb-xinerama", "xcb-xinput",
-    "xcb-xkb", "xcb-xtest", "xcb-xv", "xcb-xvmc") {
-    $pcMap{$mod} = "libxcb";
-}
-foreach my $mod ("applewmproto", "bigreqsproto", "compositeproto", "damageproto", "dmxproto",
-    "dpmsproto", "dri2proto", "dri3proto", "evieproto", "fixesproto", "fontcacheproto",
-    "fontsproto", "glproto", "inputproto", "kbproto", "lg3dproto", "presentproto",
-    "printproto", "randrproto", "recordproto", "renderproto", "resourceproto", "scrnsaverproto",
-    "trapproto", "videoproto", "windowswmproto", "xcalibrateproto", "xcmiscproto", "xextproto",
-    "xf86bigfontproto", "xf86dgaproto", "xf86driproto", "xf86miscproto", "xf86rushproto",
-    "xf86vidmodeproto", "xineramaproto", "xproto", "xproxymngproto", "xwaylandproto") {
-    $pcMap{$mod} = "xorgproto";
-}
-
-
-my $downloadCache = "./download-cache";
-mkdir $downloadCache, 0755;
-
-
-while (<>) {
-    chomp;
-    my $tarball = "$_";
-    print "\nDOING TARBALL $tarball\n";
-
-    my $pkg;
-    if ($tarball =~ s/:([a-zA-Z0-9_]+)$//) {
-      $pkg = $1;
-    } else {
-      $tarball =~ /\/((?:(?:[A-Za-z0-9]|(?:-[^0-9])|(?:-[0-9]*[a-z]))+))[^\/]*$/;
-      die unless defined $1;
-      $pkg = $1;
-      $pkg =~ s/(-|[a-f0-9]{40})//g; # Remove hyphen-minus and SHA-1
-      #next unless $pkg eq "xcbutil";
-    }
-
-    $tarball =~ /\/([^\/]*)\.(tar\.(bz2|gz|xz)|tgz)$/;
-    my $pkgName = $1;
-
-    print "  $pkg $pkgName\n";
-
-    if (defined $pkgNames{$pkg}) {
-        print "  SKIPPING\n";
-        next;
-    }
-
-    # Split by first occurrence of hyphen followed by only numbers, ends line, another hyphen follows, or SHA-1
-    my ($name, $version) = split(/-(?=[.0-9]+(?:$|-)|[a-f0-9]{40})/, $pkgName, 2);
-
-    $pkgURLs{$pkg} = $tarball;
-    $pkgNames{$pkg} = $name;
-    $pkgVersions{$pkg} = $version;
-
-    my $cachePath = catdir($downloadCache, basename($tarball));
-    my $hash;
-    my $path;
-    if (-e $cachePath) {
-        $path = readlink($cachePath);
-        $hash = `nix-hash --type sha256 --base32 --flat $cachePath`;
-    }
-    else {
-        ($hash, $path) = `PRINT_PATH=1 QUIET=1 nix-prefetch-url '$tarball'`;
-        `nix-store --realise --add-root $cachePath --indirect $path`;
-    }
-    chomp $hash;
-    chomp $path;
-    $pkgHashes{$pkg} = $hash;
-
-    print "\nunpacking $path\n";
-    my $tmpDir = File::Temp->newdir();
-    system "cd '$tmpDir' && tar xf '$path'";
-    die "cannot unpack `$path'" if $? != 0;
-    print "\n";
-
-    my $pkgDir = `echo $tmpDir/*`;
-    chomp $pkgDir;
-
-    my $provides = `find $pkgDir -name "*.pc.in"`;
-    my @provides2 = split '\n', $provides;
-    my @requires = ();
-    my @nativeRequires = ();
-
-    foreach my $pcFile (@provides2) {
-        my $pc = $pcFile;
-        $pc =~ s/.*\///;
-        $pc =~ s/.pc.in//;
-        push @{$pcProvides{$pkg}}, $pc;
-        print "PROVIDES $pc\n";
-        die "collision with $pcMap{$pc}" if defined $pcMap{$pc};
-        $pcMap{$pc} = $pkg;
-
-        open FOO, "<$pcFile" or die;
-        while (<FOO>) {
-            if (/Requires:(.*)/) {
-                my @reqs = split ' ', $1;
-                foreach my $req (@reqs) {
-                    next unless $req =~ /^[a-z]+$/;
-                    print "REQUIRE (from $pc): $req\n";
-                    push @requires, $req;
-                }
-            }
-        }
-        close FOO;
-
-    }
-
-    my $file;
-    {
-        local $/;
-        open FOO, "cd '$tmpDir'/* && grep -v '^ *#' configure.ac |";
-        $file = <FOO>;
-        close FOO;
-    }
-
-    if ($file =~ /XAW_CHECK_XPRINT_SUPPORT/) {
-        push @requires, "libXaw";
-    }
-
-    if ($file =~ /zlib is required/ || $file =~ /AC_CHECK_LIB\(z\,/) {
-        push @requires, "zlib";
-    }
-
-    if ($file =~ /Perl is required/) {
-        push @requires, "perl";
-    }
-
-    if ($file =~ /AC_PATH_PROG\(BDFTOPCF/) {
-        push @nativeRequires, "bdftopcf";
-    }
-
-    if ($file =~ /AC_PATH_PROG\(MKFONTSCALE/ || $file =~ /XORG_FONT_REQUIRED_PROG\(MKFONTSCALE/) {
-        push @nativeRequires, "mkfontscale";
-    }
-
-    if ($file =~ /AC_PATH_PROG\(MKFONTDIR/) {
-        push @nativeRequires, "mkfontscale";
-    }
-
-    if ($file =~ /AM_PATH_PYTHON/) {
-        push @nativeRequires, "python3";
-    }
-
-    if ($file =~ /AC_PATH_PROG\(FCCACHE/) {
-        # Don't run fc-cache.
-        die if defined $extraAttrs{$pkg};
-        push @{$extraAttrs{$pkg}}, "preInstall = \"installFlags=(FCCACHE=true)\";";
-    }
-
-    my $isFont;
-
-    if ($file =~ /XORG_FONT_BDF_UTILS/) {
-        push @nativeRequires, "bdftopcf", "mkfontscale";
-        $isFont = 1;
-    }
-
-    if ($file =~ /XORG_FONT_SCALED_UTILS/) {
-        push @nativeRequires, "mkfontscale";
-        $isFont = 1;
-    }
-
-    if ($file =~ /XORG_FONT_UCS2ANY/) {
-        push @nativeRequires, "fontutil", "mkfontscale";
-        $isFont = 1;
-    }
-
-    if ($isFont) {
-        push @requires, "fontutil";
-        push @{$extraAttrs{$pkg}}, "configureFlags = [ \"--with-fontrootdir=\$(out)/lib/X11/fonts\" ];";
-        push @{$extraAttrs{$pkg}}, "postPatch = ''substituteInPlace configure --replace 'MAPFILES_PATH=`pkg-config' 'MAPFILES_PATH=`\$PKG_CONFIG' '';";
-    }
-
-    if (@@ = glob("$tmpDir/*/app-defaults/")) {
-        push @nativeRequires, "wrapWithXFileSearchPathHook";
-    }
-
-    sub process {
-        my $requires = shift;
-        my $s = shift;
-        $s =~ s/\[/\ /g;
-        $s =~ s/\]/\ /g;
-        $s =~ s/\,/\ /g;
-        foreach my $req (split / /, $s) {
-            next if $req eq ">=";
-            #next if $req =~ /^\$/;
-            next if $req =~ /^[0-9]/;
-            next if $req =~ /^\s*$/;
-            next if $req eq '$REQUIRED_MODULES';
-            next if $req eq '$REQUIRED_LIBS';
-            next if $req eq '$XDMCP_MODULES';
-            next if $req eq '$XORG_MODULES';
-            print "REQUIRE: $req\n";
-            push @{$requires}, $req;
-        }
-    }
-
-    #process \@requires, $1 while $file =~ /PKG_CHECK_MODULES\([^,]*,\s*[\[]?([^\)\[]*)/g;
-    process \@requires, $1 while $file =~ /PKG_CHECK_MODULES\([^,]*,([^\)\,]*)/g;
-    process \@requires, $1 while $file =~ /AC_SEARCH_LIBS\([^,]*,([^\)\,]*)/g;
-    process \@requires, $1 while $file =~ /MODULES=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /REQUIRED_LIBS=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /REQUIRED_MODULES=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /REQUIRES=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /X11_REQUIRES=\'(.*)\'/g;
-    process \@requires, $1 while $file =~ /XDMCP_MODULES=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /XORG_MODULES=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /NEEDED=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /ivo_requires=\"(.*)\"/g;
-    process \@requires, $1 while $file =~ /XORG_DRIVER_CHECK_EXT\([^,]*,([^\)]*)\)/g;
-
-    push @nativeRequires, "gettext" if $file =~ /USE_GETTEXT/;
-    push @requires, "libxslt" if $pkg =~ /libxcb/;
-    push @nativeRequires, "meson", "ninja" if $pkg =~ /libxcvt/;
-    push @nativeRequires, "m4" if $pkg =~ /xcbutil/;
-    push @requires, "gperf", "xorgproto" if $pkg =~ /xcbutil/;
-
-    print "REQUIRES $pkg => @requires\n";
-    print "NATIVE_REQUIRES $pkg => @nativeRequires\n";
-    $pkgRequires{$pkg} = \@requires;
-    $pkgNativeRequires{$pkg} = \@nativeRequires;
-
-    print "done\n";
-}
-
-
-print "\nWRITE OUT\n";
-
-open OUT, ">default.nix";
-
-print OUT "";
-print OUT <<EOF;
-# THIS IS A GENERATED FILE.  DO NOT EDIT!
-{
-  lib,
-  appres,
-  bdftopcf,
-  bitmap,
-  editres,
-  font-adobe-100dpi,
-  font-adobe-75dpi,
-  font-adobe-utopia-100dpi,
-  font-adobe-utopia-75dpi,
-  font-adobe-utopia-type1,
-  font-alias,
-  font-arabic-misc,
-  font-bh-100dpi,
-  font-bh-75dpi,
-  font-bh-lucidatypewriter-100dpi,
-  font-bh-lucidatypewriter-75dpi,
-  font-bh-ttf,
-  font-bh-type1,
-  font-bitstream-100dpi,
-  font-bitstream-75dpi,
-  font-bitstream-type1,
-  font-cronyx-cyrillic,
-  font-cursor-misc,
-  font-daewoo-misc,
-  font-dec-misc,
-  font-encodings,
-  font-ibm-type1,
-  font-isas-misc,
-  font-jis-misc,
-  font-micro-misc,
-  font-misc-cyrillic,
-  font-misc-ethiopic,
-  font-misc-meltho,
-  font-misc-misc,
-  font-mutt-misc,
-  font-schumacher-misc,
-  font-screen-cyrillic,
-  font-sony-misc,
-  font-sun-misc,
-  fonttosfnt,
-  font-util,
-  font-winitzki-cyrillic,
-  font-xfree86-type1,
-  gccmakedep,
-  iceauth,
-  ico,
-  imake,
-  libapplewm,
-  libdmx,
-  libfontenc,
-  libfs,
-  libice,
-  libpciaccess,
-  libpthread-stubs,
-  libsm,
-  libwindowswm,
-  libx11,
-  libxau,
-  libxaw,
-  libxcb,
-  libxcb-cursor,
-  libxcb-errors,
-  libxcb-image,
-  libxcb-keysyms,
-  libxcb-render-util,
-  libxcb-util,
-  libxcb-wm,
-  libxcomposite,
-  libxcursor,
-  libxcvt,
-  libxdamage,
-  libxdmcp,
-  libxext,
-  libxfixes,
-  libxfont_1,
-  libxfont_2,
-  libxft,
-  libxi,
-  libxinerama,
-  libxkbfile,
-  libxmu,
-  libxp,
-  libxpm,
-  libxpresent,
-  libxrandr,
-  libxrender,
-  libxres,
-  libxscrnsaver,
-  libxshmfence,
-  libxt,
-  libxtst,
-  libxv,
-  libxvmc,
-  libxxf86dga,
-  libxxf86misc,
-  libxxf86vm,
-  listres,
-  lndir,
-  luit,
-  makedepend,
-  mkfontscale,
-  oclock,
-  pixman,
-  sessreg,
-  setxkbmap,
-  smproxy,
-  tab-window-manager,
-  transset,
-  util-macros,
-  viewres,
-  wrapWithXFileSearchPathHook,
-  x11perf,
-  xauth,
-  xbacklight,
-  xbitmaps,
-  xcalc,
-  xcb-proto,
-  xclock,
-  xcmsdb,
-  xcompmgr,
-  xconsole,
-  xcursorgen,
-  xcursor-themes,
-  xdm,
-  xdpyinfo,
-  xdriinfo,
-  xev,
-  xeyes,
-  xf86-input-evdev,
-  xf86-input-joystick,
-  xf86-input-keyboard,
-  xf86-input-libinput,
-  xf86-input-mouse,
-  xf86-input-synaptics,
-  xf86-input-vmmouse,
-  xf86-input-void,
-  xf86-video-amdgpu,
-  xf86-video-apm,
-  xf86-video-ark,
-  xf86-video-ast,
-  xf86-video-ati,
-  xf86-video-chips,
-  xf86-video-cirrus,
-  xf86-video-dummy,
-  xf86-video-fbdev,
-  xf86-video-geode,
-  xf86-video-i128,
-  xf86-video-i740,
-  xf86-video-intel,
-  xf86-video-mga,
-  xf86-video-neomagic,
-  xf86-video-nouveau,
-  xf86-video-nv,
-  xf86-video-omap,
-  xf86-video-openchrome,
-  xf86-video-qxl,
-  xf86-video-r128,
-  xf86-video-s3virge,
-  xf86-video-savage,
-  xf86-video-siliconmotion,
-  xf86-video-sis,
-  xf86-video-sisusb,
-  xf86-video-suncg6,
-  xf86-video-sunffb,
-  xf86-video-sunleo,
-  xf86-video-tdfx,
-  xf86-video-trident,
-  xf86-video-v4l,
-  xf86-video-vbox,
-  xf86-video-vesa,
-  xf86-video-vmware,
-  xf86-video-voodoo,
-  xfd,
-  xfontsel,
-  xfs,
-  xfsinfo,
-  xgamma,
-  xgc,
-  xhost,
-  xinit,
-  xinput,
-  xkbcomp,
-  xkbevd,
-  xkbprint,
-  xkbutils,
-  xkeyboard-config,
-  xkill,
-  xload,
-  xlsatoms,
-  xlsclients,
-  xlsfonts,
-  xmag,
-  xmessage,
-  xmodmap,
-  xmore,
-  xorg-cf-files,
-  xorg-docs,
-  xorgproto,
-  xorg-server,
-  xorg-sgml-doctools,
-  xpr,
-  xprop,
-  xrandr,
-  xrdb,
-  xrefresh,
-  xset,
-  xsetroot,
-  xsm,
-  xstdcmap,
-  xtrans,
-  xvfb,
-  xvinfo,
-  xwd,
-  xwininfo,
-  xwud,
-}:
-
-self: with self; {
-
-  inherit
-    appres
-    bdftopcf
-    bitmap
-    editres
-    fonttosfnt
-    gccmakedep
-    iceauth
-    ico
-    imake
-    libdmx
-    libfontenc
-    libpciaccess
-    libxcb
-    libxcvt
-    libxkbfile
-    libxshmfence
-    listres
-    lndir
-    luit
-    makedepend
-    mkfontscale
-    oclock
-    pixman
-    sessreg
-    setxkbmap
-    smproxy
-    transset
-    viewres
-    wrapWithXFileSearchPathHook
-    x11perf
-    xauth
-    xbacklight
-    xbitmaps
-    xcalc
-    xclock
-    xcmsdb
-    xcompmgr
-    xconsole
-    xcursorgen
-    xdm
-    xdpyinfo
-    xdriinfo
-    xev
-    xeyes
-    xfd
-    xfontsel
-    xfs
-    xfsinfo
-    xgamma
-    xgc
-    xhost
-    xinit
-    xinput
-    xkbcomp
-    xkbevd
-    xkbprint
-    xkbutils
-    xkill
-    xload
-    xlsatoms
-    xlsclients
-    xlsfonts
-    xmag
-    xmessage
-    xmodmap
-    xmore
-    xorgproto
-    xpr
-    xprop
-    xrandr
-    xrdb
-    xrefresh
-    xset
-    xsetroot
-    xsm
-    xstdcmap
-    xtrans
-    xvfb
-    xvinfo
-    xwd
-    xwininfo
-    xwud
-    ;
-  encodings = font-encodings;
-  fontadobe100dpi = font-adobe-100dpi;
-  fontadobe75dpi = font-adobe-75dpi;
-  fontadobeutopia100dpi = font-adobe-utopia-100dpi;
-  fontadobeutopia75dpi = font-adobe-utopia-75dpi;
-  fontadobeutopiatype1 = font-adobe-utopia-type1;
-  fontalias = font-alias;
-  fontarabicmisc = font-arabic-misc;
-  fontbh100dpi = font-bh-100dpi;
-  fontbh75dpi = font-bh-75dpi;
-  fontbhlucidatypewriter100dpi = font-bh-lucidatypewriter-100dpi;
-  fontbhlucidatypewriter75dpi = font-bh-lucidatypewriter-75dpi;
-  fontbhttf = font-bh-ttf;
-  fontbhtype1 = font-bh-type1;
-  fontbitstream100dpi = font-bitstream-100dpi;
-  fontbitstream75dpi = font-bitstream-75dpi;
-  fontbitstreamtype1 = font-bitstream-type1;
-  fontcronyxcyrillic = font-cronyx-cyrillic;
-  fontcursormisc = font-cursor-misc;
-  fontdaewoomisc = font-daewoo-misc;
-  fontdecmisc = font-dec-misc;
-  fontibmtype1 = font-ibm-type1;
-  fontisasmisc = font-isas-misc;
-  fontjismisc = font-jis-misc;
-  fontmicromisc = font-micro-misc;
-  fontmisccyrillic = font-misc-cyrillic;
-  fontmiscethiopic = font-misc-ethiopic;
-  fontmiscmeltho = font-misc-meltho;
-  fontmiscmisc = font-misc-misc;
-  fontmuttmisc = font-mutt-misc;
-  fontschumachermisc = font-schumacher-misc;
-  fontscreencyrillic = font-screen-cyrillic;
-  fontsonymisc = font-sony-misc;
-  fontsunmisc = font-sun-misc;
-  fontutil = font-util;
-  fontwinitzkicyrillic = font-winitzki-cyrillic;
-  fontxfree86type1 = font-xfree86-type1;
-  libAppleWM = libapplewm;
-  libFS = libfs;
-  libICE = libice;
-  libpthreadstubs = libpthread-stubs;
-  libSM = libsm;
-  libWindowsWM = libwindowswm;
-  libX11 = libx11;
-  libXau = libxau;
-  libXaw = libxaw;
-  libXcomposite = libxcomposite;
-  libXcursor = libxcursor;
-  libXdamage = libxdamage;
-  libXdmcp = libxdmcp;
-  libXext = libxext;
-  libXfixes = libxfixes;
-  libXfont2 = libxfont_2;
-  libXfont = libxfont_1;
-  libXft = libxft;
-  libXi = libxi;
-  libXinerama = libxinerama;
-  libXmu = libxmu;
-  libXp = libxp;
-  libXpm = libxpm;
-  libXpresent = libxpresent;
-  libXrandr = libxrandr;
-  libXrender = libxrender;
-  libXres = libxres;
-  libXScrnSaver = libxscrnsaver;
-  libXt = libxt;
-  libXtst = libxtst;
-  libXv = libxv;
-  libXvMC = libxvmc;
-  libXxf86dga = libxxf86dga;
-  libXxf86misc = libxxf86misc;
-  libXxf86vm = libxxf86vm;
-  twm = tab-window-manager;
-  utilmacros = util-macros;
-  xcbproto = xcb-proto;
-  xcbutilcursor = libxcb-cursor;
-  xcbutilerrors = libxcb-errors;
-  xcbutilimage = libxcb-image;
-  xcbutilkeysyms = libxcb-keysyms;
-  xcbutil = libxcb-util;
-  xcbutilrenderutil = libxcb-render-util;
-  xcbutilwm = libxcb-wm;
-  xcursorthemes = xcursor-themes;
-  xf86inputevdev = xf86-input-evdev;
-  xf86inputjoystick = xf86-input-joystick;
-  xf86inputkeyboard = xf86-input-keyboard;
-  xf86inputlibinput = xf86-input-libinput;
-  xf86inputmouse = xf86-input-mouse;
-  xf86inputsynaptics = xf86-input-synaptics;
-  xf86inputvmmouse = xf86-input-vmmouse;
-  xf86inputvoid = xf86-input-void;
-  xf86videoamdgpu = xf86-video-amdgpu;
-  xf86videoapm = xf86-video-apm;
-  xf86videoark = xf86-video-ark;
-  xf86videoast = xf86-video-ast;
-  xf86videoati = xf86-video-ati;
-  xf86videochips = xf86-video-chips;
-  xf86videocirrus = xf86-video-cirrus;
-  xf86videodummy = xf86-video-dummy;
-  xf86videofbdev = xf86-video-fbdev;
-  xf86videogeode = xf86-video-geode;
-  xf86videoi128 = xf86-video-i128;
-  xf86videoi740 = xf86-video-i740;
-  xf86videointel = xf86-video-intel;
-  xf86videomga = xf86-video-mga;
-  xf86videoneomagic = xf86-video-neomagic;
-  xf86videonouveau = xf86-video-nouveau;
-  xf86videonv = xf86-video-nv;
-  xf86videoomap = xf86-video-omap;
-  xf86videoopenchrome = xf86-video-openchrome;
-  xf86videoqxl = xf86-video-qxl;
-  xf86videor128 = xf86-video-r128;
-  xf86videos3virge = xf86-video-s3virge;
-  xf86videosavage = xf86-video-savage;
-  xf86videosiliconmotion = xf86-video-siliconmotion;
-  xf86videosis = xf86-video-sis;
-  xf86videosisusb = xf86-video-sisusb;
-  xf86videosuncg6 = xf86-video-suncg6;
-  xf86videosunffb = xf86-video-sunffb;
-  xf86videosunleo = xf86-video-sunleo;
-  xf86videotdfx = xf86-video-tdfx;
-  xf86videotrident = xf86-video-trident;
-  xf86videov4l = xf86-video-v4l;
-  xf86videovboxvideo = xf86-video-vbox;
-  xf86videovesa = xf86-video-vesa;
-  xf86videovmware = xf86-video-vmware;
-  xf86videovoodoo = xf86-video-voodoo;
-  xkeyboardconfig = xkeyboard-config;
-  xorgcffiles = xorg-cf-files;
-  xorgdocs = xorg-docs;
-  xorgserver = xorg-server;
-  xorgsgmldoctools = xorg-sgml-doctools;
-
-EOF
-
-
-foreach my $pkg (sort (keys %pkgURLs)) {
-    print "$pkg\n";
-
-    my %nativeRequires = ();
-    my @nativeBuildInputs;
-    foreach my $req (sort @{$pkgNativeRequires{$pkg}}) {
-        if (defined $pcMap{$req}) {
-            # Some packages have .pc that depends on itself.
-            next if $pcMap{$req} eq $pkg;
-            if (!defined $nativeRequires{$pcMap{$req}}) {
-                push @nativeBuildInputs, $pcMap{$req};
-                $nativeRequires{$pcMap{$req}} = 1;
-            }
-        } else {
-            print "  NOT FOUND: $req\n";
-        }
-    }
-    my %requires = ();
-    my @buildInputs;
-    foreach my $req (sort @{$pkgRequires{$pkg}}) {
-        if (defined $pcMap{$req}) {
-            # Some packages have .pc that depends on itself.
-            next if $pcMap{$req} eq $pkg;
-            if (!defined $requires{$pcMap{$req}}) {
-                push @buildInputs, $pcMap{$req};
-                $requires{$pcMap{$req}} = 1;
-            }
-        } else {
-            print "  NOT FOUND: $req\n";
-        }
-    }
-
-    my $nativeBuildInputsStr = join "", map { $_ . " " } @nativeBuildInputs;
-    my $buildInputsStr = join "", map { $_ . " " } @buildInputs;
-
-    sub uniq {
-        my %seen;
-        my @res = ();
-        foreach my $s (@_) {
-            if (!defined $seen{$s}) {
-                $seen{$s} = 1;
-                push @res, $s;
-            }
-        }
-        return @res;
-    }
-
-    my @arguments = @buildInputs;
-    push @arguments, @nativeBuildInputs;
-    unshift @arguments, "stdenv", "pkg-config", "fetchurl";
-    my $argumentsStr = join ", ", uniq @arguments;
-
-    my $extraAttrsStr = "";
-    if (defined $extraAttrs{$pkg}) {
-      $extraAttrsStr = join "", map { "\n    " . $_ } @{$extraAttrs{$pkg}};
-    }
-
-    my $pcProvidesStr = "";
-    if (defined $pcProvides{$pkg}) {
-      $pcProvidesStr = join "", map { "\"" . $_ . "\" " } (sort @{$pcProvides{$pkg}});
-    }
-
-    print OUT <<EOF
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  $pkg = callPackage ({ $argumentsStr, testers }: stdenv.mkDerivation (finalAttrs: {
-    pname = "$pkgNames{$pkg}";
-    version = "$pkgVersions{$pkg}";
-    builder = ./builder.sh;
-    src = fetchurl {
-      url = "$pkgURLs{$pkg}";
-      sha256 = "$pkgHashes{$pkg}";
-    };
-    hardeningDisable = [ "bindnow" "relro" ];
-    strictDeps = true;
-    nativeBuildInputs = [ pkg-config $nativeBuildInputsStr];
-    buildInputs = [ $buildInputsStr];$extraAttrsStr
-    passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    meta = {
-      pkgConfigModules = [ $pcProvidesStr];
-      platforms = lib.platforms.unix;
-    };
-  })) {};
-
-EOF
-}
-
-print OUT "}\n";
-
-close OUT;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
deleted file mode 100644
index 8ae25cca55fb..000000000000
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  callPackage,
-  lib,
-  config,
-  stdenv,
-  makeWrapper,
-  fetchurl,
-  fetchpatch,
-  fetchFromGitLab,
-  buildPackages,
-  automake,
-  autoconf,
-  libiconv,
-  libtool,
-  intltool,
-  gettext,
-  gzip,
-  python3,
-  perl,
-  freetype,
-  tradcpp,
-  fontconfig,
-  meson,
-  ninja,
-  ed,
-  fontforge,
-  libGL,
-  spice-protocol,
-  zlib,
-  libGLU,
-  dbus,
-  libunwind,
-  libdrm,
-  netbsd,
-  ncompress,
-  updateAutotoolsGnuConfigScriptsHook,
-  mesa,
-  udev,
-  bootstrap_cmds,
-  bison,
-  flex,
-  clangStdenv,
-  autoreconfHook,
-  mcpp,
-  libepoxy,
-  openssl,
-  pkg-config,
-  llvm,
-  libxslt,
-  libxcrypt,
-  hwdata,
-  xorg,
-  windows,
-  libgbm,
-  mesa-gl-headers,
-  dri-pkgconfig-stub,
-}:
-self: super:
-{
-  mkfontdir = xorg.mkfontscale;
-}
-# deprecate some packages
-// lib.optionalAttrs config.allowAliases {
-  fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
-  libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
-  xtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
-  xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
-  xf86videoglint = throw ''
-    The Xorg GLINT/Permedia video driver has been broken since xorg 21.
-    see https://gitlab.freedesktop.org/xorg/driver/xf86-video-glint/-/issues/1
-  ''; # added 2025-12-13
-  xf86videonewport = throw "The Xorg Newport video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
-  xf86videotga = throw "The Xorg TGA (aka DEC 21030) video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
-  xf86videowsfb = throw "The Xorg BSD wsdisplay framebuffer video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
-}
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/servers/x11/xorg/update.py b/pkgs/servers/x11/xorg/update.py
deleted file mode 100755
index 65a2fe190a17..000000000000
--- a/pkgs/servers/x11/xorg/update.py
+++ /dev/null
@@ -1,103 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure --keep NIX_PATH -i python3 -p nix git nixfmt "python3.withPackages (ps: [ ps. packaging ps.beautifulsoup4 ps.requests ])"
-
-# Usage: Run ./update.py from the directory containing tarballs.list. The script checks for the
-# latest versions of all packages, updates the expressions if any update is found, and commits
-# any changes.
-
-import subprocess
-
-import requests
-from bs4 import BeautifulSoup
-from packaging import version
-
-mirror = "mirror://xorg/"
-allversions = {}
-
-print("Downloading latest version info...")
-
-# xorg packages
-for component in [
-    "individual/app",
-    "individual/data",
-    "individual/data/xkeyboard-config",
-    "individual/doc",
-    "individual/driver",
-    "individual/font",
-    "individual/lib",
-    "individual/proto",
-    "individual/util",
-    "individual/xcb",
-    "individual/xserver",
-]:
-    url = "https://xorg.freedesktop.org/releases/{}/".format(component)
-    r = requests.get(url)
-    soup = BeautifulSoup(r.text, "html.parser")
-    for a in soup.table.find_all("a"):
-        href = a["href"]
-        if not href.endswith((".tar.bz2", ".tar.gz", ".tar.xz")):
-            continue
-
-        pname, rem = href.rsplit("-", 1)
-        ver, _, ext = rem.rsplit(".", 2)
-
-        if "rc" in ver:
-            continue
-
-        entry = allversions.setdefault(f"{mirror}{component}/{pname}", ([], {}))
-        entry[0].append(version.parse(ver))
-        entry[1][ver] = f"{mirror}{component}/{href}"
-
-print("Finding updated versions...")
-
-with open("./tarballs.list") as f:
-    lines_tarballs = f.readlines()
-
-updated_tarballs = []
-changes = {}
-changes_text = []
-for line in lines_tarballs:
-    line = line.rstrip("\n")
-
-    if line.startswith(mirror):
-        pname, rem = line.rsplit("-", 1)
-        if line.startswith(mirror):
-            ver, _, _ = rem.rsplit(".", 2)
-        else:
-            ver, _ = rem.rsplit(".", 1)
-
-        if pname not in allversions:
-            print("# WARNING: no version found for {}".format(pname))
-            continue
-
-        highest = max(allversions[pname][0])
-        if highest > version.parse(ver):
-            line = allversions[pname][1][str(highest)]
-            text = f"{pname.split('/')[-1]}: {ver} -> {str(highest)}"
-            print(f"    Updating {text}")
-            changes[pname] = line
-            changes_text.append(text)
-
-    updated_tarballs.append(line)
-
-if len(changes) == 0:
-    print("No updates found")
-    exit()
-
-print("Updating tarballs.list...")
-
-with open("./tarballs.list", "w") as f:
-    f.writelines(f'{tarball}\n' for tarball in updated_tarballs)
-
-print("Generating updated expr (slow)...")
-
-subprocess.run(["./generate-expr-from-tarballs.pl", "tarballs.list"], check=True)
-
-print("Formatting generated expr...")
-
-subprocess.run(["nixfmt", "default.nix"], check=True)
-
-print("Committing...")
-
-subprocess.run(["git", "add", "default.nix", "tarballs.list"], check=True)
-subprocess.run(["git", "commit", "-mxorg.*: update\n\n%s" % "\n".join(changes_text)], check=True)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1902a0b75c07..c08a146ed9c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9402,26 +9402,13 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  xorg =
-    let
-      # Use `lib.callPackageWith __splicedPackages` rather than plain `callPackage`
-      # so as not to have the newly bound xorg items already in scope,  which would
-      # have created a cycle.
-      overrides = lib.callPackageWith __splicedPackages ../servers/x11/xorg/overrides.nix {
-        inherit (buildPackages.darwin) bootstrap_cmds;
-        udev = if stdenv.hostPlatform.isLinux then udev else null;
-        libdrm = if stdenv.hostPlatform.isLinux then libdrm else null;
-      };
-
-      generatedPackages = lib.callPackageWith __splicedPackages ../servers/x11/xorg/default.nix { };
-
-      xorgPackages = makeScopeWithSplicing' {
-        otherSplices = generateSplicesForMkScope "xorg";
-        f = lib.extends overrides generatedPackages;
-      };
-
-    in
-    recurseIntoAttrs xorgPackages;
+  xorg = recurseIntoAttrs (makeScopeWithSplicing' {
+    otherSplices = generateSplicesForMkScope "xorg";
+    # Use `lib.callPackageWith __splicedPackages` rather than plain `callPackage`
+    # so as not to have the newly bound xorg items already in scope,  which would
+    # have created a cycle.
+    f = lib.callPackageWith __splicedPackages ../servers/x11/xorg { };
+  });
 
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix { }).${version};
