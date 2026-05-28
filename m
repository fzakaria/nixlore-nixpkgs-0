From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitimasu: use installFonts
Date: Thu, 28 May 2026 21:06:19 +0000
Message-ID: <525352.patch.69f4858ea007@nixpkgs.nixlore.dev>
In-Reply-To: <525352@nixpkgs.nixlore.dev>
References: <525352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525352/commits/69f4858ea0074fa3c32437182a11d03c3a11f96b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitimasu/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/mitimasu/package.nix b/pkgs/by-name/mi/mitimasu/package.nix
index dfed49ca118d..4264803940d1 100644
--- a/pkgs/by-name/mi/mitimasu/package.nix
+++ b/pkgs/by-name/mi/mitimasu/package.nix
@@ -2,11 +2,17 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 stdenvNoCC.mkDerivation {
   pname = "mitimasu";
   version = "0-unstable-2023-10-24";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "kemomimi-no-sato";
     repo = "mitimasu-webfont";
@@ -14,16 +20,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-yiAnIVZY9DoIborO/s2KSlt6Zq1kAjKewLd30qBQqio=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/fonts/truetype fonts/mitimasu.ttf
-    install -m444 -Dt $out/share/fonts/eot fonts/mitimasu.eot
-    install -m444 -Dt $out/share/fonts/woff fonts/mitimasu.woff
-    install -m444 -Dt $out/share/fonts/woff2 fonts/mitimasu.woff2
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Mitimasu webfont";
