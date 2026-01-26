From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Mon, 26 Jan 2026 17:08:25 +0000
Message-ID: <484079.patch.129cc6fc18ad@nixpkgs.nixlore.dev>
In-Reply-To: <484079@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079/commits/129cc6fc18ad188186a6870cc893bb521bbe0747
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.swi-prolog.org/ChangeLog?branch=stable&from=9.2.9&to=10.0.2

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sw/swi-prolog/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index 748f0699c8a3..bb43d50cc166 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -10,9 +10,9 @@
   openssl,
   gmp,
   gperftools,
-  readline,
   libedit,
   libarchive,
+  libicns,
 
   # optional dependencies
   withDb ? true,
@@ -78,7 +78,7 @@
 
 let
   # minorVersion is even for stable, odd for unstable
-  version = "9.2.9";
+  version = "10.0.2";
 
   # This package provides several with* options, which replaces the old extraLibraries option.
   # This error should help users that still use this option find their way to these flags.
@@ -125,18 +125,25 @@ stdenv.mkDerivation {
     owner = "SWI-Prolog";
     repo = "swipl";
     tag = "V${version}";
-    hash = "sha256-M0stUwiD3Auz5OsmgVJFWg2RAswu42UUp8bafqZOC7A=";
+    hash = "sha256-w9BzcnXS2sqHsLXYEcfhZ1niKpifffiDtm8EcJ6cG9g=";
     fetchSubmodules = true;
   };
 
-  # Add the packInstall path to the swipl pack search path
   postPatch = ''
+    # Add the packInstall path to the swipl pack search path
     echo "user:file_search_path(pack, '$out/lib/swipl/extra-pack')." >> boot/init.pl
+
+    # iconutil is unavailable, replace with png2icns from libicns
+    substituteInPlace desktop/make_icns.sh \
+      --replace-fail 'iconutil -c icns "$ICONSET_DIR" -o "$OUTPUT"' 'png2icns "$OUTPUT" "$INPUT"'
   '';
 
   nativeBuildInputs = [
     cmake
     ninja
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libicns
   ];
 
   buildInputs = [
@@ -146,7 +153,6 @@ stdenv.mkDerivation {
     openssl
     gperftools
     gmp
-    readline
     libedit
   ]
   ++ optionalDependencies;
