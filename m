From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] inconsolata-lgc: use installFonts
Date: Fri, 22 May 2026 18:15:19 +0000
Message-ID: <523106.patch.8961107f9764@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106/commits/8961107f9764f2a5334fff0b58688e3205280ce4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index adbe4def4dd6..45d3719d47fc 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fontforge,
+  installFonts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,12 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0dqjj3mlc28s8ljnph6l086b4j9r5dly4fldq59crycwys72zzai";
   };
 
-  nativeBuildInputs = [ fontforge ];
+  nativeBuildInputs = [
+    fontforge
+    installFonts
+  ];
 
   installPhase = ''
-    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
-    find . -name '*.otf' -exec install -m444 -Dt $out/share/fonts/opentype {} \;
+    runHook preInstall
     install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} LICENSE README
+    runHook postInstall
   '';
 
   meta = {
