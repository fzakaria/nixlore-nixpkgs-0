From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nikto: 2.5.0 -> 2.6.0
Date: Thu, 07 May 2026 17:19:34 +0000
Message-ID: <517763.patch.a44414b51fb1@nixpkgs.nixlore.dev>
In-Reply-To: <517763@nixpkgs.nixlore.dev>
References: <517763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517763/commits/a44414b51fb143d14b1dafcdf97c9a18e001cb44
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nikto/nix-wrapper-fix.patch | 32 +++++++++------------
 pkgs/by-name/ni/nikto/package.nix           | 13 ++++++---
 2 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ni/nikto/nix-wrapper-fix.patch b/pkgs/by-name/ni/nikto/nix-wrapper-fix.patch
index bc05d774577e..5dda9edd8681 100644
--- a/pkgs/by-name/ni/nikto/nix-wrapper-fix.patch
+++ b/pkgs/by-name/ni/nikto/nix-wrapper-fix.patch
@@ -2,25 +2,21 @@ diff --git a/program/nikto.pl b/program/nikto.pl
 index 2cb07f9..323e666 100755
 --- a/program/nikto.pl
 +++ b/program/nikto.pl
-@@ -243,7 +243,7 @@ sub config_init {
-     # Guess Nikto current directory
-     my $NIKTODIR = abs_path($0);
-     chomp($NIKTODIR);
--    $NIKTODIR =~ s#[\\/]nikto.pl$##;
-+    $NIKTODIR =~ s#[\\/]bin[\\/]\.nikto-wrapped$##;
+@@ -269,6 +269,7 @@
+     # Use RealBin to get absolute path even if script was invoked via symlink
+     my $NIKTODIR = $FindBin::RealBin || $FindBin::Bin;
+     $NIKTODIR = File::Spec->rel2abs($NIKTODIR) if defined $NIKTODIR;
++    $NIKTODIR =~ s#[\\/]bin$##;
  
      # Guess user's home directory -- to support Windows
      foreach my $var (split(/ /, "HOME USERPROFILE")) {
-@@ -251,10 +251,10 @@ sub config_init {
-     }
- 
-     # Read the conf files in order (previous values are over-written with each, if multiple found)
--    push(@CF, "$NIKTODIR/nikto.conf.default");
-+    push(@CF,"$NIKTODIR/etc/nikto.conf.default");
-     push(@CF, "/etc/nikto.conf");
-     push(@CF, "$home/nikto.conf");
--    push(@CF, "$NIKTODIR/nikto.conf");
-+    push(@CF,"$NIKTODIR/etc/nikto.conf");
+@@ -280,8 +281,8 @@
+     # Priority: --config option > local configs > user home > system-wide
+     push(@CF, "$VARIABLES{'configfile'}")
+       if defined $VARIABLES{'configfile'} && $VARIABLES{'configfile'} ne "";
+-    push(@CF, File::Spec->catfile($NIKTODIR, "nikto.conf"))         if defined $NIKTODIR;
+-    push(@CF, File::Spec->catfile($NIKTODIR, "nikto.conf.default")) if defined $NIKTODIR;
++    push(@CF, File::Spec->catfile($NIKTODIR, "etc", "nikto.conf"))         if defined $NIKTODIR;
++    push(@CF, File::Spec->catfile($NIKTODIR, "etc", "nikto.conf.default")) if defined $NIKTODIR;
      push(@CF, "nikto.conf");
-     push(@CF, "$VARIABLES{'configfile'}");
- 
+     push(@CF, File::Spec->catfile($home, "nikto.conf")) if defined $home;
diff --git a/pkgs/by-name/ni/nikto/package.nix b/pkgs/by-name/ni/nikto/package.nix
index 4018e6f7f788..1f3c1bd1239f 100644
--- a/pkgs/by-name/ni/nikto/package.nix
+++ b/pkgs/by-name/ni/nikto/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "2.5.0";
+  version = "2.6.0";
 in
 stdenv.mkDerivation rec {
   pname = "nikto";
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "sullo";
     repo = "nikto";
     rev = version;
-    sha256 = "sha256-lWiDbWc2BWAUgyaIm0tvZytja02WogYRoc7na4sHiNM=";
+    sha256 = "sha256-iHOdMlfcKhvQCsCjWge6K+0h8kkgXa0Uii9o3YRQP5w=";
   };
 
   # Nikto searches its configuration file based on its current path
@@ -29,8 +29,11 @@ stdenv.mkDerivation rec {
     # EXECDIR needs to be changed to the path where we copy the programs stuff
     # Forcing SSLeay is needed for SSL support (the auto mode doesn't seem to work otherwise)
     substituteInPlace program/nikto.conf.default \
-      --replace "# EXECDIR=/opt/nikto" "EXECDIR=$out/share" \
-      --replace "LW_SSL_ENGINE=auto" "LW_SSL_ENGINE=SSLeay"
+      --replace-fail "# EXECDIR=/opt/nikto" "EXECDIR=$out/share" \
+      --replace-fail "LW_SSL_ENGINE=auto" "LW_SSL_ENGINE=SSLeay"
+    # Disable update check which prompts you to do a git pull and is not applicable for nixpkg
+    substituteInPlace program/nikto.pl \
+      --replace-fail "check_updates()" ""
   '';
 
   nativeBuildInputs = [
@@ -41,6 +44,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     perlPackages.perl
     perlPackages.NetSSLeay
+    perlPackages.JSON
+    perlPackages.XMLWriter
   ];
 
   installPhase = ''
