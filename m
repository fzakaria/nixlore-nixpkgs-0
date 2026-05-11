From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: use installFonts hook
Date: Mon, 11 May 2026 10:58:02 +0000
Message-ID: <519005.patch.a218ed93e4e3@nixpkgs.nixlore.dev>
In-Reply-To: <519005@nixpkgs.nixlore.dev>
References: <519005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519005/commits/a218ed93e4e35a1ccabc9adc802e3b830afb4b42
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/fonts.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/wine/fonts.nix b/pkgs/applications/emulators/wine/fonts.nix
index 9620d51cb74e..94b2d74440a4 100644
--- a/pkgs/applications/emulators/wine/fonts.nix
+++ b/pkgs/applications/emulators/wine/fonts.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   callPackage,
+  installFonts,
 }:
 let
   src = (callPackage ./sources.nix { }).stable;
@@ -13,9 +14,9 @@ stdenv.mkDerivation {
   sourceRoot = "wine-${src.version}/fonts";
   inherit src;
 
-  installPhase = ''
-    install *.ttf -Dt $out/share/fonts/wine
-  '';
+  nativeBuildInputs = [
+    installFonts
+  ];
 
   meta = {
     description = "Microsoft replacement fonts by the Wine project";
