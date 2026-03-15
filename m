From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] openmoji: use installFonts hook
Date: Sun, 15 Mar 2026 11:02:22 +0000
Message-ID: <500040.patch.ad094fddeaa3@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040/commits/ad094fddeaa34d92296c78fd8623ebd5d1b6271c
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index f8def2919da2..f302b8352be8 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -6,6 +6,7 @@
   python3Packages,
   woff2,
   xmlstarlet,
+  installFonts,
   # available color formats: ["cbdt" "glyf_colr_0" "glyf_colr_1" "sbix" "picosvgz" "untouchedsvgz"]
   # available black formats: ["glyf"]
   fontFormats ? [
@@ -51,6 +52,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-4dYtLaABu88z25Ud/cuOECajxSJWR01qcTIZNWN7Fhw=";
   };
 
+  outputs = [
+    "out"
+    "webfonts"
+  ];
+
   patches = [
     # fix paths and variables for nix build and skip generating font demos
     ./build.patch
@@ -61,6 +67,7 @@ stdenvNoCC.mkDerivation rec {
     python3Packages.fonttools
     woff2
     xmlstarlet
+    installFonts
   ];
 
   methods_black = builtins.filter (m: builtins.elem m fontFormats) methods.black;
@@ -87,11 +94,6 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype $out/share/fonts/woff2
-    cp build/fonts/*/*.ttf $out/share/fonts/truetype/
-    cp build/fonts/*/*.woff2 $out/share/fonts/woff2/
-
     runHook postInstall
   '';
 
