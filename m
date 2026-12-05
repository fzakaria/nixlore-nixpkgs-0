From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] powermanga: 0.93.1 -> 0.93.1-unstable-2022-02-22
Date: Sat, 05 Dec 2026 12:19:01 +0000
Message-ID: <597910.patch.0f477a0c56a6@nixpkgs.nixlore.dev>
In-Reply-To: <597910@nixpkgs.nixlore.dev>
References: <597910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597910/commits/0f477a0c56a6f27c9623fe511abfefab3f0e9192
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/powermanga/package.nix | 65 ++++++++++++++++----------
 1 file changed, 41 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 50f51acc53e7..99b44a7d3a8b 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -1,45 +1,62 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  autoconf,
-  automake,
-  SDL,
-  SDL_mixer,
-  libpng,
+  fetchFromGitHub,
+  cmake,
+  SDL2,
+  SDL2_mixer,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "powermanga";
-  version = "0.93.1";
+  version = "0.93.1-unstable-2022-02-22";
 
-  src = fetchurl {
-    url = "https://linux.tlk.fr/games/Powermanga/download/powermanga-${finalAttrs.version}.tgz";
-    sha256 = "sha256-2nU/zoOQWm2z/Y6mXHDFfWYjYshsQp1saVRBcUT5Q+g=";
+  src = fetchFromGitHub {
+    owner = "brunonymous";
+    repo = "Powermanga";
+    rev = "da3de33822d02b6c9f8850e630da0401f65344e4";
+    hash = "sha256-MKm+vzoZHS8Iu2bFxBHFUtRlFlXJJQli4gFI3ugpJh0=";
   };
 
   nativeBuildInputs = [
-    autoconf
-    automake
+    cmake
   ];
 
   buildInputs = [
-    SDL
-    SDL_mixer
-    libpng
+    SDL2
+    SDL2_mixer
   ];
 
-  preConfigure = ''
-    ./bootstrap
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (lib.cmakeBool "POWERMANGA_SDL2" true)
+    (lib.cmakeBool "USE_SDLMIXER" true)
+  ];
+
+  # The game looks for its data in $PREFIX/share/games/powermanga
+  env.NIX_CFLAGS_COMPILE = ''-DPREFIX="${placeholder "out"}"'';
+
+  # The CMake build has no install rules
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 powermanga -t $out/bin
+
+    cd ..
+    data=$out/share/games/powermanga
+    mkdir -p $data
+    cp -r data graphics sounds texts $data/
+    find $data -name 'Makefile*' -delete
+    rm $data/texts/config.ini
+
+    install -Dm644 powermanga.6 -t $out/share/man/man6
+    install -Dm644 man/powermanga.fr.6 $out/share/man/fr/man6/powermanga.6
+
+    runHook postInstall
   '';
 
-  installFlags = [
-    # Default is $(out)/games
-    "gamesdir=$(out)/bin"
-    # We set the scoredir to $TMPDIR.
-    # Otherwise it will try to write in /var/games at install time
-    "scoredir=$(TMPDIR)"
-  ];
+  passthru.updateScript = unstableGitUpdater { };
 
   meta = {
     homepage = "https://linux.tlk.fr/games/Powermanga/";
