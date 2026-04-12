From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] texpresso: small semantic changes
Date: Sun, 12 Apr 2026 09:03:21 +0000
Message-ID: <509216.patch.a8eca96edb54@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216/commits/a8eca96edb54dde86c6a23116a505773b86b1bc6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texpresso/package.nix | 48 ++++++++++++++++-----------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index 6ee830876cdd..5427a98ddd5b 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -1,19 +1,25 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   makeWrapper,
-  writeScript,
-  mupdf,
-  SDL2,
-  re2c,
+
+  # buildInputs
   freetype,
-  jbig2dec,
-  harfbuzz,
-  openjpeg,
   gumbo,
+  harfbuzz,
+  jbig2dec,
   libjpeg,
+  mupdf,
+  openjpeg,
+  re2c,
+  SDL2,
+
+  # passthru
   callPackage,
+  writeScript,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,28 +46,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    mupdf
-    SDL2
-    re2c
     freetype
-    jbig2dec
-    harfbuzz
-    openjpeg
     gumbo
+    harfbuzz
+    jbig2dec
     libjpeg
+    mupdf
+    openjpeg
+    re2c
+    SDL2
   ];
 
-  buildFlags = [ "texpresso" ];
+  buildFlags = [
+    "texpresso"
+  ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=implicit-function-declaration"
-    ]
-  );
+    ];
+  };
 
   installPhase = ''
     runHook preInstall
-    install -Dm0755 -t "$out/bin/" "build/texpresso"
+    install -D -t "$out/bin/" "build/texpresso"
     runHook postInstall
   '';
 
