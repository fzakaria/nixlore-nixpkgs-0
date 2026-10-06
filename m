From: "Raven Hallsby" <raven@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] octavePackages.general: Add & run autoreconfHook
Date: Tue, 06 Oct 2026 16:47:12 +0000
Message-ID: <570937.patch.cebae3790c9f@nixpkgs.nixlore.dev>
In-Reply-To: <570937@nixpkgs.nixlore.dev>
References: <570937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570937/commits/cebae3790c9fb8a7b3ed8baeb1e46440242a9981
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes compilation issues. The vendored
autoconf-configure-generated scripts (config.sub and config.guess)
are, as of 2026-10-06, date-stamped with 2025-07-10. This is old
enough that Octave internals have changed and we should re-generate
the autoconf & automake stuff.
---
 .../development/octave-modules/general/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
index 8ce80b719369..78713776fffc 100644
--- a/pkgs/development/octave-modules/general/default.nix
+++ b/pkgs/development/octave-modules/general/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   pkg-config,
+  autoreconfHook,
   nettle,
 }:
 
@@ -17,12 +18,25 @@ buildOctavePackage rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoreconfHook
   ];
 
   buildInputs = [
     nettle
   ];
 
+  # autoreconfHook provides an autoreconfPhase that is run as a
+  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
+  # before buildOctavePackage's buildPhase re-tars it up into a format for later
+  # consumption by Octave's "pkg build" command.
+  preAutoreconf = ''
+    pushd src
+    rm -rf config.*
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/general/";
     license = lib.licenses.gpl3Plus;
