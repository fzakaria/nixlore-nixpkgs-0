From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] wine: use installFonts hook
Date: Sun, 15 Mar 2026 11:02:19 +0000
Message-ID: <500040.patch.b775859b00b3@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040/commits/b775859b00b378fd64a967d32e296a85da748c0f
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
