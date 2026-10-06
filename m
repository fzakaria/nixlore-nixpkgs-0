From: "Raven Hallsby" <raven@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] octavePackages.strings: Update to 1.3.2
Date: Tue, 06 Oct 2026 16:47:11 +0000
Message-ID: <570937.patch.b8cc3b474bb5@nixpkgs.nixlore.dev>
In-Reply-To: <570937@nixpkgs.nixlore.dev>
References: <570937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570937/commits/b8cc3b474bb55d855a071ee571237ec8aa3a6ea7
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream source migrated to GitHub. Change where we fetch from to
reflect that, and add nix-update-script so r-ryantm catches updates in
the future.

Run autoreconf in the src directory with C++ files so they match the
Octave version we are using.
---
 .../octave-modules/strings/default.nix        | 49 +++++++++++++------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/octave-modules/strings/default.nix b/pkgs/development/octave-modules/strings/default.nix
index 29230c4aec81..b5adb9e69dde 100644
--- a/pkgs/development/octave-modules/strings/default.nix
+++ b/pkgs/development/octave-modules/strings/default.nix
@@ -2,42 +2,61 @@
   buildOctavePackage,
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
+  autoreconfHook,
   pcre2,
+  nix-update-script,
 }:
 
 buildOctavePackage rec {
   pname = "strings";
-  version = "1.3.1";
+  version = "1.3.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-9l5eYgzw5K85trRAJW9eMYZxvf0RDNxDlD0MtwrSCLc=";
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-strings";
+    tag = "release-${version}";
+    sha256 = "sha256-VkF6GF//NbiEcWqSo48QeKqoJR8zvk1KWGzVJwhzHRU=";
   };
 
   nativeBuildInputs = [
     pkg-config
+    autoreconfHook
   ];
 
   buildInputs = [
     pcre2
   ];
 
-  # The gripes library no longer exists.
-  # https://build.opensuse.org/package/view_file/openSUSE:Backports:SLE-15-SP3/octave-forge-strings/octave-forge-strings.spec
-  # toascii is a deprecated function. Has been fixed in recent commits, but has
-  # not been released yet.
-  # https://sourceforge.net/p/octave/strings/ci/2db1dbb75557eef94605cb4ac682783ab78ac8d8/
-  patchPhase = ''
-    sed -i -s -e 's/gripes.h/errwarn.h/' -e 's/gripe_/err_/g' src/*.cc
-    sed -i s/toascii/double/g inst/*.m
+  # autoreconfHook provides an autoreconfPhase that is run as a
+  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
+  # before buildOctavePackage's buildPhase re-tars it up into a format for later
+  # consumption by Octave's "pkg build" command.
+  preAutoreconf = ''
+    pushd src
+    rm -rf config.*
   '';
+  postAutoreconf = ''
+    popd
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(.*)"
+    ];
+  };
 
   meta = {
     homepage = "https://gnu-octave.github.io/packages/strings/";
-    license = lib.licenses.gpl3Plus;
-    # Claims to have a freebsd license, but I found none.
+    # No license file, but has copyright header in files.
+    license = [
+      # The .m files are GPL3+
+      lib.licenses.gpl3Plus
+      # The C++ files are BSD2
+      lib.licenses.bsd2
+    ];
     maintainers = with lib.maintainers; [ ravenjoad ];
     description = "Additional functions for manipulation and analysis of strings";
     # Some pcre symbols claimed to be missing
