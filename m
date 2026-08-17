From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffcut: init at 2.0
Date: Mon, 17 Aug 2026 08:26:45 +0000
Message-ID: <553568.patch.a960a16ac049@nixpkgs.nixlore.dev>
In-Reply-To: <553568@nixpkgs.nixlore.dev>
References: <553568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553568/commits/a960a16ac049db958b2d3c2946bfc2595f996f54
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffcut/package.nix | 57 +++++++++++++++++++++++++++++++
 pkgs/by-name/ff/ffcut/which.patch | 49 ++++++++++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/ff/ffcut/package.nix
 create mode 100644 pkgs/by-name/ff/ffcut/which.patch

diff --git a/pkgs/by-name/ff/ffcut/package.nix b/pkgs/by-name/ff/ffcut/package.nix
new file mode 100644
index 000000000000..0cbfc5b9b284
--- /dev/null
+++ b/pkgs/by-name/ff/ffcut/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ffmpeg,
+  makeWrapper,
+  perlPackages,
+}:
+
+let
+  perlDeps = with perlPackages; [
+    TimeDate
+    FileWhich
+  ];
+  whichPatch = ./which.patch;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ffcut";
+  version = "2.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://youbroketheinternet.org/overlay/media-video/ffcut/files/ffcut";
+    hash = "sha256-XouN1zHUMpkPRvzWOAz/4OjmKULWhN7XSRQlowP92bs=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ perlPackages.perl ];
+
+  patchPhase = ''
+    patch < ${whichPatch}
+  '';
+
+  unpackPhase = ''
+    sourceRoot=.
+    cp $src $sourceRoot/ffcut
+  '';
+
+  installPhase = ''
+    install -D $sourceRoot/ffcut $out/bin/ffcut
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/ffcut \
+      --set PERL5LIB "${perlPackages.makePerlPath perlDeps}" \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+  '';
+
+  meta = {
+    description = "Lossless video snipping CLI tool using ffmpeg or mp4box";
+    mainProgram = "ffcut";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.dvn0 ];
+  };
+})
diff --git a/pkgs/by-name/ff/ffcut/which.patch b/pkgs/by-name/ff/ffcut/which.patch
new file mode 100644
index 000000000000..3ba1bc932f95
--- /dev/null
+++ b/pkgs/by-name/ff/ffcut/which.patch
@@ -0,0 +1,49 @@
+--- ffcut	2026-04-03 06:01:49.000000000 -0500
++++ ffcut	2026-04-04 12:15:22.841303648 -0500
+@@ -13,6 +13,7 @@
+ sub debug() { 0 }
+ 
+ use File::stat;
++use File::Which;
+ use Date::Format;
+ use IPC::Open3 qw( open3 );
+ use Term::ANSIColor qw(:constants);
+@@ -34,8 +35,8 @@
+ $MPARMS .= ' -osdlevel 3' unless $opt_T;
+ my $DEFLEN = 10;
+ 
+-$has_mp4box = &which('MP4Box') || &which('mp4box');
+-$has_ffmpeg = &which('ffmpeg');
++$has_mp4box = which 'MP4Box' || which 'mp4box';
++$has_ffmpeg = which 'ffmpeg';
+ 
+ if (! -r $start) {
+ 	&ffcut($output, $start, $end);
+@@ -230,8 +231,8 @@
+ 	# Ideally they should be identical, but they frequently aren't.
+ 	return unless $opt_x or $opt_S or $opt_q;
+ 
+-	my $has_mplayer = &which('mplayer');
+-	#my $has_mpv = &which('mpv');
++	my $has_mplayer = which 'mplayer';
++	my $has_mpv = which 'mpv';
+ 	my $prefer_mpv = $has_mpv || $has_mplayer;
+ 	my $prefer_mplayer = $has_mplayer || $has_mpv;
+ 	die "Neither mpv nor mplayer available on this system"
+@@ -274,16 +275,6 @@
+ 	return $tmp < $min ? $tmp * 60 : $tmp;
+ }
+ 
+-# if your system doesn't have "which" we're in trouble
+-# even BSD has which in that place, so it is ok to use full path
+-sub which {
+-	my $cmd = shift;
+-	$_ = `/usr/bin/which $cmd 2>&1`;
+-	print STDERR "which $cmd: $_" if debug & 1;
+-	/^(\S+)\s*$/;
+-	return $1;
+-}
+-
+ __END__
+ 
+ =pod
