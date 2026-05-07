From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kode-mono: 1.206 -> 1.207, use installFonts
Date: Thu, 07 May 2026 06:33:52 +0000
Message-ID: <517559.patch.b2b4da79f294@nixpkgs.nixlore.dev>
In-Reply-To: <517559@nixpkgs.nixlore.dev>
References: <517559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517559/commits/b2b4da79f29459dd2bc8f654ca57400095c7e6cd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kode-mono/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ko/kode-mono/package.nix b/pkgs/by-name/ko/kode-mono/package.nix
index 685309375d0a..6f6f3f78f07f 100644
--- a/pkgs/by-name/ko/kode-mono/package.nix
+++ b/pkgs/by-name/ko/kode-mono/package.nix
@@ -2,24 +2,24 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kode-mono";
-  version = "1.206";
+  version = "1.207";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
   src = fetchzip {
-    url = "https://github.com/isaozler/kode-mono/releases/download/${finalAttrs.version}/kode-mono-fonts.zip";
-    hash = "sha256-0EZTlSqGCavSwjpKcEFv2L/bkKLE2jLyBWPSnmxQ3ww=";
-    stripRoot = false;
+    url = "https://github.com/isaozler/kode-mono/releases/download/${finalAttrs.version}/kode-mono-${finalAttrs.version}.zip";
+    hash = "sha256-C1RM61qUEdX81t26nYCa2tnFq3tKR1DSZ8I3FUIbFiQ=";
   };
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 kode-mono-fonts/fonts/ttf/*.ttf      -t $out/share/fonts/truetype/
-    install -Dm644 kode-mono-fonts/fonts/variable/*.ttf -t $out/share/fonts/truetype/
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Custom-designed typeface explicitly created for the developer community";
