From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inconsolata-lgc: 1.3 -> 3.420
Date: Thu, 05 Nov 2026 14:09:14 +0000
Message-ID: <583628.patch.f4957abe0028@nixpkgs.nixlore.dev>
In-Reply-To: <583628@nixpkgs.nixlore.dev>
References: <583628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583628/commits/f4957abe0028f7b0d75f149207319a18683103be
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 35 ++++++++++-----------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index 8888a4e91e03..3ca81787491f 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -1,29 +1,28 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  fontforge,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "inconsolata-lgc";
-  version = "1.3";
+  version = "3.420";
 
-  src = fetchFromGitHub {
-    owner = "MihailJP";
-    repo = "Inconsolata-LGC";
-    rev = "8adfef7a7316fcd2e9a5857054c7cdb2babeb35d";
-    sha256 = "0dqjj3mlc28s8ljnph6l086b4j9r5dly4fldq59crycwys72zzai";
+  src = fetchzip {
+    url = "https://github.com/MihailJP/Inconsolata-LGC/releases/download/v${finalAttrs.version}/InconsolataLGC-FullTTF-${finalAttrs.version}.tar.xz";
+    hash = "sha256-2Y05H+hoGAcTPFiFHTntvjAF5vVwe3QRr/3cfjjdAlc=";
   };
 
-  nativeBuildInputs = [ fontforge ];
+  nativeBuildInputs = [ installFonts ];
 
-  installPhase = ''
-    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
-    find . -name '*.otf' -exec install -m444 -Dt $out/share/fonts/opentype {} \;
-    install -m444 -Dt $out/share/doc/${pname}-${version} LICENSE README
+  postInstall = ''
+    install -Dm444 -t $out/share/doc/${finalAttrs.pname} ChangeLog OFL.txt README.md
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fork of Inconsolata font, with proper support of Cyrillic and Greek";
     longDescription = ''
@@ -48,12 +47,12 @@ stdenv.mkDerivation rec {
       Changes inherited from Inconsolata-dz:
       * Straight quotation marks.
     '';
-
-    # See `License.txt' for details.
     license = lib.licenses.ofl;
+    changelog = "https://github.com/MihailJP/Inconsolata-LGC/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/MihailJP/Inconsolata-LGC";
     maintainers = with lib.maintainers; [
       avnik
     ];
+    platforms = lib.platforms.all;
   };
-}
+})
