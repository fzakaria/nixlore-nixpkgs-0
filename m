From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hack-font: use installFonts
Date: Sat, 28 Mar 2026 12:32:09 +0000
Message-ID: <504355.patch.254ce4fd60ec@nixpkgs.nixlore.dev>
In-Reply-To: <504355@nixpkgs.nixlore.dev>
References: <504355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504355/commits/254ce4fd60ec79a679e1c7e1fa54ba1b34db1170
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hack-font/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ha/hack-font/package.nix b/pkgs/by-name/ha/hack-font/package.nix
index 07bbb88f947e..79ec601d1590 100644
--- a/pkgs/by-name/ha/hack-font/package.nix
+++ b/pkgs/by-name/ha/hack-font/package.nix
@@ -2,24 +2,23 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "hack-font";
   version = "3.003";
 
+  outputs = [
+    "out"
+  ];
+
   src = fetchzip {
     url = "https://github.com/chrissimpkins/Hack/releases/download/v${version}/Hack-v${version}-ttf.zip";
     hash = "sha256-SxF4kYp9aL/9L9EUniquFadzWt/+PcvhUQOIOvCrFRM=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Typeface designed for source code";
