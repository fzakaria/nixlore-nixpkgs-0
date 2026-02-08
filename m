From: "LPbigFish" <lpbyblock@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ta-lib: 0.4.0 -> 0.6.4
Date: Sun, 08 Feb 2026 18:23:16 +0000
Message-ID: <488412.patch.fe0ec4e48b02@nixpkgs.nixlore.dev>
In-Reply-To: <488412@nixpkgs.nixlore.dev>
References: <488412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488412/commits/fe0ec4e48b0265b64ea3effce3ecd39bfeb20e35
X-GitHub-Login: LPbigFish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch upstream source to the official repository at https://github.com/TA-lib/ta-lib. The previous source was outdated.
---
 pkgs/by-name/ta/ta-lib/package.nix | 49 ++++++++++++++++++------------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
index 31cfee9f0d43..5549db11dd4e 100644
--- a/pkgs/by-name/ta/ta-lib/package.nix
+++ b/pkgs/by-name/ta/ta-lib/package.nix
@@ -2,33 +2,42 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoconf,
   autoreconfHook,
-  pkg-config,
+  automake,
+  libtool,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation rec {
   pname = "ta-lib";
-  version = "0.4.0";
+  version = "0.6.4";
+
   src = fetchFromGitHub {
-    owner = "rafa-dot-el";
-    repo = "talib";
-    rev = finalAttrs.version;
-    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
+    owner = "TA-lib";
+    repo = "ta-lib";
+    rev = "v${version}";
+    sha256 = "sha256-aTRiScPNWsGDwJvumZXlMilvSDYZVDWgpeZ2F/S5WgQ=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [
+    autoconf
+    automake
+    libtool
   ];
-  hardeningDisable = [ "format" ];
 
-  meta = {
-    description = "Add technical analysis to your own financial market trading applications";
-    mainProgram = "ta-lib-config";
-    homepage = "https://ta-lib.org/";
-    license = lib.licenses.bsd3;
+  configureFlags = [
+    "--libdir=${placeholder "out"}/lib"
+  ];
 
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ rafael ];
+  meta = with lib; {
+    description = "A widely used library for technical analysis of financial market data";
+    homepage = "https://ta-lib.org/";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      rafael
+      lpbigfish
+    ];
   };
-})
+}
