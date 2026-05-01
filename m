From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alegreya-sans: use installFonts
Date: Fri, 01 May 2026 20:25:50 +0000
Message-ID: <515603.patch.1b99c95cadff@nixpkgs.nixlore.dev>
In-Reply-To: <515603@nixpkgs.nixlore.dev>
References: <515603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515603/commits/1b99c95cadff9d113471e84b066e605f320f3205
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alegreya-sans/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/al/alegreya-sans/package.nix b/pkgs/by-name/al/alegreya-sans/package.nix
index c44919858224..db936895d056 100644
--- a/pkgs/by-name/al/alegreya-sans/package.nix
+++ b/pkgs/by-name/al/alegreya-sans/package.nix
@@ -1,13 +1,19 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alegreya-sans";
   version = "2.008";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "huertatipografica";
     repo = "Alegreya-Sans";
@@ -15,12 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0xz5lq9fh0pj02ifazhddzh792qkxkz1z6ylj26d93wshc90jl5g";
   };
 
-  installPhase = ''
-    install -D -m 444 fonts/otf/* -t $out/share/fonts/otf
-    install -D -m 444 fonts/ttf/* -t $out/share/fonts/ttf
-    install -D -m 444 fonts/webfonts/*.woff -t $out/share/fonts/woff
-    install -D -m 444 fonts/webfonts/*.woff2 -t $out/share/fonts/woff2
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Humanist sans serif family with a calligraphic feeling";
