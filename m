From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cm_unicode: use installFonts
Date: Tue, 03 Mar 2026 01:21:16 +0000
Message-ID: <496050.patch.b711a6e9193b@nixpkgs.nixlore.dev>
In-Reply-To: <496050@nixpkgs.nixlore.dev>
References: <496050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496050/commits/b711a6e9193b8759d9f65f5b3cf30dc7808c73f5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cm_unicode/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cm_unicode/package.nix b/pkgs/by-name/cm/cm_unicode/package.nix
index ce4488e3c6ce..239d0d9cbe5c 100644
--- a/pkgs/by-name/cm/cm_unicode/package.nix
+++ b/pkgs/by-name/cm/cm_unicode/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,10 +14,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-VIp+vk1IYbEHW15wMrfGVOPqg1zBZDpgFx+jlypOHCg=";
   };
 
-  installPhase = ''
+  nativeBuildInputs = [ installFonts ];
+
+  InstallPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/fonts/opentype *.otf
     install -m444 -Dt $out/share/doc/${pname}-${version}    README FontLog.txt
 
     runHook postInstall
