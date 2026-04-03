From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] times-newer-roman: use installFonts
Date: Fri, 03 Apr 2026 16:12:08 +0000
Message-ID: <506333.patch.3f672122e2c4@nixpkgs.nixlore.dev>
In-Reply-To: <506333@nixpkgs.nixlore.dev>
References: <506333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506333/commits/3f672122e2c4b2db121cfd32fdab8766f61c64c4
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/times-newer-roman/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ti/times-newer-roman/package.nix b/pkgs/by-name/ti/times-newer-roman/package.nix
index 6424001b4a81..42016783e89b 100644
--- a/pkgs/by-name/ti/times-newer-roman/package.nix
+++ b/pkgs/by-name/ti/times-newer-roman/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,14 +15,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-wO4rxyJNQyhRLpswCYKXdeiXy5G+iWyxulYCHZb60QM=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/opentype
-    cp *.otf $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Font that looks just like Times New Roman, except each character is 5-10% wider";
