From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swipe-guess: 0.2.1 -> 0.3.1
Date: Wed, 17 Sep 2025 11:41:35 +0000
Message-ID: <443712.patch.a1e570511921@nixpkgs.nixlore.dev>
In-Reply-To: <443712@nixpkgs.nixlore.dev>
References: <443712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443712/commits/a1e570511921c7449ae536797eb295d7c2821e80
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swipe-guess/package.nix | 32 ++++++++++++-------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sw/swipe-guess/package.nix b/pkgs/by-name/sw/swipe-guess/package.nix
index d7d46749c6f6..7c34fdfcf4ca 100644
--- a/pkgs/by-name/sw/swipe-guess/package.nix
+++ b/pkgs/by-name/sw/swipe-guess/package.nix
@@ -2,32 +2,32 @@
   lib,
   stdenv,
   fetchFromSourcehut,
+  scdoc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "swipe-guess";
-  version = "0.2.1";
+  version = "0.3.1";
 
   src = fetchFromSourcehut {
     owner = "~earboxer";
     repo = "swipeGuess";
-    rev = "v${version}";
-    hash = "sha256-8bPsnqjLeeZ7btTre9j1T93VWY9+FdBdJdxyvBVt34s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zpV7A42wzoRZBpDBQUKGFCnLNJELqQE69fJTx8TN4uE=";
   };
 
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    ${lib.getExe stdenv.cc} swipeGuess.c -o swipeGuess
-
-    runHook postBuild
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "docs words-qwerty-en" "docs" \
+      --replace-fail 'install -m644 words-qwerty-en -D -t "$(DESTDIR)/$(PREFIX)/share/swipeGuess/words/"' ""
   '';
 
-  postInstall = ''
-    install -Dm555 swipeGuess -t $out/bin
-  '';
+  nativeBuildInputs = [ scdoc ];
+
+  makeFlags = [
+    "PREFIX="
+    "DESTDIR=${placeholder "out"}"
+  ];
 
   meta = {
     description = "Completion plugin for touchscreen-keyboards on mobile devices";
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
