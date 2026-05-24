From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyphen: 2.8.8 -> 2.8.9, switch to github
Date: Sun, 24 May 2026 14:57:48 +0000
Message-ID: <523638.patch.857aca1e78b1@nixpkgs.nixlore.dev>
In-Reply-To: <523638@nixpkgs.nixlore.dev>
References: <523638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523638/commits/857aca1e78b13278e34b95205aafd6ef757f4c78
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hyphen` moved releases and repository to `github`. Switch source fetch
there and slightly refresh the derivation.

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/libraries/hyphen/default.nix | 43 +++++++++----------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
index 214149fc1f23..1be6ebb50247 100644
--- a/pkgs/development/libraries/hyphen/default.nix
+++ b/pkgs/development/libraries/hyphen/default.nix
@@ -1,33 +1,31 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   perl,
 }:
 
-let
-  version = "2.8.8";
-  folder =
-    with builtins;
-    let
-      parts = splitVersion version;
-    in
-    concatStringsSep "." [
-      (elemAt parts 0)
-      (elemAt parts 1)
-    ];
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hyphen";
-  inherit version;
+  version = "2.8.9";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    perl
+  ];
 
-  nativeBuildInputs = [ perl ];
+  strictDeps = true;
 
-  src = fetchurl {
-    url = "https://sourceforge.net/projects/hunspell/files/Hyphen/${folder}/${pname}-${version}.tar.gz";
-    sha256 = "01ap9pr6zzzbp4ky0vy7i1983fwyqy27pl0ld55s30fdxka3ciih";
+  src = fetchFromGitHub {
+    owner = "hunspell";
+    repo = "hyphen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F7PJQjEiE5t5i1gi5B8wzrwAJQl8FWzopRA8uDsaZBc=";
   };
 
+  enableParallelBuilding = true;
+
   # Do not install the en_US dictionary.
   installPhase = ''
     runHook preInstall
@@ -36,14 +34,15 @@ stdenv.mkDerivation rec {
     make install-includeHEADERS
 
     # license
-    install -D -m644 COPYING "$out/share/licenses/${pname}/LICENSE"
+    install -D -m644 COPYING "$out/share/licenses/hyphen/LICENSE"
     runHook postInstall
   '';
 
   meta = {
+    changelog = "https://github.com/hunspell/hyphen/blob/${finalAttrs.src.tag}/NEWS";
     description = "Text hyphenation library";
     mainProgram = "substrings.pl";
-    homepage = "https://sourceforge.net/projects/hunspell/files/Hyphen/";
+    homepage = "https://github.com/hunspell/hyphen";
     platforms = lib.platforms.all;
     license = with lib.licenses; [
       gpl2
@@ -51,4 +50,4 @@ stdenv.mkDerivation rec {
       mpl11
     ];
   };
-}
+})
