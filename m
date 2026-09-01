From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-mono: Use installFonts hook
Date: Tue, 01 Sep 2026 17:13:17 +0000
Message-ID: <558855.patch.3bd263d45c39@nixpkgs.nixlore.dev>
In-Reply-To: <558855@nixpkgs.nixlore.dev>
References: <558855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558855/commits/3bd263d45c39267be8a323d189b2cb1e8d50d322
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-mono/package.nix | 30 +++++++++++-----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
index 5584347e5a2b..9968269b93e1 100644
--- a/pkgs/by-name/je/jetbrains-mono/package.nix
+++ b/pkgs/by-name/je/jetbrains-mono/package.nix
@@ -2,25 +2,26 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  python313Packages,
+  python3Packages,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jetbrains-mono";
   version = "2.304";
 
   src = fetchFromGitHub {
     owner = "jetbrains";
     repo = "jetbrainsmono";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SW9d5yVud2BWUJpDOlqYn1E1cqicIHdSZjbXjqOAQGw=";
   };
 
   env."PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION" = "python";
 
   nativeBuildInputs = [
-    # Currently broken on 3.14
-    python313Packages.gftools
+    python3Packages.gftools
+    installFonts
   ];
 
   buildPhase = ''
@@ -29,21 +30,20 @@ stdenvNoCC.mkDerivation rec {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 -t "$out/share/fonts/opentype/" fonts/otf/*.otf
-    install -Dm644 -t "$out/share/fonts/truetype/" fonts/ttf/*.ttf
-    install -Dm644 -t "$out/share/fonts/truetype/" fonts/variable/*.ttf
-    install -Dm644 -t "$out/share/fonts/WOFF2/" fonts/webfonts/*.woff2
-    runHook postInstall
-  '';
+  # gftools pulls in ninja which we don't need here.
+  dontUseNinjaInstall = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
   meta = {
     description = "Typeface made for developers";
     homepage = "https://jetbrains.com/mono/";
-    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${version}/Changelog.md";
+    changelog = "https://github.com/JetBrains/JetBrainsMono/blob/v${finalAttrs.src.tag}/Changelog.md";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ vinnymeller ];
     platforms = lib.platforms.all;
   };
-}
+})
