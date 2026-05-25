From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.miscellaneous: Run autoreconf hook on compiled sources
Date: Mon, 25 May 2026 15:45:29 +0000
Message-ID: <524066.patch.b9cb769b1f8a@nixpkgs.nixlore.dev>
In-Reply-To: <524066@nixpkgs.nixlore.dev>
References: <524066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524066/commits/b9cb769b1f8aaf86990d25f493e3eb6ad851baa3
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/miscellaneous/default.nix   | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/octave-modules/miscellaneous/default.nix b/pkgs/development/octave-modules/miscellaneous/default.nix
index da71663faaac..3fb837be1443 100644
--- a/pkgs/development/octave-modules/miscellaneous/default.nix
+++ b/pkgs/development/octave-modules/miscellaneous/default.nix
@@ -6,6 +6,8 @@
   # Build-time dependencies
   ncurses, # >= 5
   units,
+  pkg-config,
+  autoreconfHook,
 }:
 
 buildOctavePackage rec {
@@ -19,6 +21,11 @@ buildOctavePackage rec {
     sha256 = "sha256-IF5kBd7RD2+gooRTNtv2XDPJcpIZlsu8QXlO3f3nD/Q=";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
   buildInputs = [
     ncurses
   ];
@@ -27,6 +34,17 @@ buildOctavePackage rec {
     units
   ];
 
+  # autoreconfHook provides an autoreconfPhase that is run as a
+  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
+  # before buildOctavePackage's buildPhase re-tars it up into a format for later
+  # consumption by Octave's "pkg build" command.
+  preAutoreconf = ''
+    pushd src
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
