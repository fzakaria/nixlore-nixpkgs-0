From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eb-garamond: switch to installFonts
Date: Tue, 03 Mar 2026 10:55:37 +0000
Message-ID: <496174.patch.b062bc95b75e@nixpkgs.nixlore.dev>
In-Reply-To: <496174@nixpkgs.nixlore.dev>
References: <496174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496174/commits/b062bc95b75eb158452d7590563304598b65a991
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/eb-garamond/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
index c4e589d66aca..9bd15582bb78 100644
--- a/pkgs/by-name/eb/eb-garamond/package.nix
+++ b/pkgs/by-name/eb/eb-garamond/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
   python3,
   ttfautohint-nox,
 }:
@@ -16,7 +17,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-ajieKhTeH6yv2qiE2xqnHFoMS65//4ZKiccAlC2PXGQ=";
   };
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   nativeBuildInputs = [
+    installFonts
     (python3.withPackages (p: [ p.fontforge ]))
     ttfautohint-nox
   ];
@@ -32,13 +39,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # installFonts adds a hook to `postInstall` that installs fonts
+  # into the correct directories
   installPhase = ''
     runHook preInstall
-
-    install -Dm644 build/*.ttf  -t $out/share/fonts/truetype
-    install -Dm644 build/*.otf  -t $out/share/fonts/opentype
-    install -Dm644 build/*.woff -t $out/share/fonts/woff
-
     runHook postInstall
   '';
 
