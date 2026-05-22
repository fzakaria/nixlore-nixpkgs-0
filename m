From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] inconsolata-lgc: 1.3 -> 2.200
Date: Fri, 22 May 2026 18:15:21 +0000
Message-ID: <523106.patch.5ba14174170e@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106/commits/5ba14174170e695d1d36e01d92c9d74a6386f42e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 34 ++++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index 45d3719d47fc..9ad9a1f7aa30 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -2,29 +2,48 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fontforge,
+  python3,
   installFonts,
+  ruby,
+  ttfautohint-nox,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "inconsolata-lgc";
-  version = "1.3";
+  version = "2.220";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MihailJP";
     repo = "Inconsolata-LGC";
-    rev = "8adfef7a7316fcd2e9a5857054c7cdb2babeb35d";
-    sha256 = "0dqjj3mlc28s8ljnph6l086b4j9r5dly4fldq59crycwys72zzai";
+    tag = "LGC-${finalAttrs.version}";
+    hash = "sha256-NNYcLWxWAykcxkRTUS1aE32fFuDJwmycpa9loytSGtw=";
   };
 
   nativeBuildInputs = [
-    fontforge
+    (python3.withPackages (p: [
+      p.fontforge
+      p.fontforge-ref-sel-util
+      p.fontmake
+      p.fonttools
+    ]))
     installFonts
+    ruby
+    ttfautohint-nox
   ];
 
+  postPatch = ''
+    patchShebangs --build *.py *.rb
+  '';
+
+  enableParallelBuilding = true;
+
+  dontInstallWebfonts = true;
   installPhase = ''
     runHook preInstall
-    install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} LICENSE README
+    installFont woff $out/share/fonts/woff
+    installFont woff2 $out/share/fonts/woff2
+    install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} OFL.txt README.md
     runHook postInstall
   '';
 
@@ -53,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
       * Straight quotation marks.
     '';
 
-    # See `License.txt' for details.
     license = lib.licenses.ofl;
     homepage = "https://github.com/MihailJP/Inconsolata-LGC";
     maintainers = with lib.maintainers; [
