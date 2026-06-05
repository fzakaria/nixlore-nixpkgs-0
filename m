From: "Seudonym" <wk170179@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inter: use installFonts
Date: Fri, 05 Jun 2026 07:45:00 +0000
Message-ID: <528264.patch.0cb64fad203b@nixpkgs.nixlore.dev>
In-Reply-To: <528264@nixpkgs.nixlore.dev>
References: <528264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528264/commits/0cb64fad203bd8729ab3aabab7d98ffef83c5329
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inter/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/inter/package.nix b/pkgs/by-name/in/inter/package.nix
index afe7ecea9380..1378a93ff670 100644
--- a/pkgs/by-name/in/inter/package.nix
+++ b/pkgs/by-name/in/inter/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
-
 stdenvNoCC.mkDerivation rec {
   pname = "inter";
   version = "4.1";
@@ -14,15 +14,13 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-5vdKKvHAeZi6igrfpbOdhZlDX2/5+UvzlnCQV6DdqoQ=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp Inter.ttc InterVariable*.ttf $out/share/fonts/truetype
-
-    runHook postInstall
+  nativeBuildInputs = [ installFonts ];
+  postPatch = ''
+    rm extras/ -rf
   '';
 
+  dontInstallWebfonts = true;
+
   meta = {
     homepage = "https://rsms.me/inter/";
     description = "Typeface specially designed for user interfaces";
