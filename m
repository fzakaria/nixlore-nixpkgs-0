From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biz-ud-gothic: use installFonts
Date: Wed, 01 Apr 2026 12:32:19 +0000
Message-ID: <505683.patch.856df3a6eff1@nixpkgs.nixlore.dev>
In-Reply-To: <505683@nixpkgs.nixlore.dev>
References: <505683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505683/commits/856df3a6eff1583e0e54f25a4da07c772cbd89cd
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biz-ud-gothic/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/biz-ud-gothic/package.nix b/pkgs/by-name/bi/biz-ud-gothic/package.nix
index 17db66a647e5..9c23d687f81d 100644
--- a/pkgs/by-name/bi/biz-ud-gothic/package.nix
+++ b/pkgs/by-name/bi/biz-ud-gothic/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
   nix-update-script,
 }:
 
@@ -17,13 +18,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-7PlIrQX1fnFHXm7mjfoOCVp3GSnLT2GlVZdSoZbh/s4=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  sourceRoot = "${finalAttrs.src.name}/fonts";
 
-    install -Dm444 fonts/ttf/*.ttf -t "$out/share/fonts/truetype/"
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru = {
     updateScript = nix-update-script { };
