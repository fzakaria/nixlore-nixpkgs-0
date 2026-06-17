From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vazir-code-font: use installFonts
Date: Wed, 17 Jun 2026 07:12:59 +0000
Message-ID: <532554.patch.92616c40a269@nixpkgs.nixlore.dev>
In-Reply-To: <532554@nixpkgs.nixlore.dev>
References: <532554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532554/commits/92616c40a2694c03a6e87656b93eebb36f619638
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vazir-code-font/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/vazir-code-font/package.nix b/pkgs/by-name/va/vazir-code-font/package.nix
index 2d1ac5467d54..8b5814a0ff31 100644
--- a/pkgs/by-name/va/vazir-code-font/package.nix
+++ b/pkgs/by-name/va/vazir-code-font/package.nix
@@ -2,26 +2,24 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vazir-code-font";
   version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "rastikerdar";
     repo = "vazir-code-font";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-iBojse3eHr4ucZtPfpkN+mmO6sEExY8WcAallyPgMsI=";
   };
-
-  installPhase = ''
-    runHook preInstall
-
-    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
-
-    runHook postInstall
-  '';
+  outputs = [
+    "out"
+    "webfont"
+  ];
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/rastikerdar/vazir-code-font";
@@ -30,4 +28,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.dearrude ];
   };
-}
+})
