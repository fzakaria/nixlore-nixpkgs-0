From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-icons: use installFonts hook
Date: Wed, 01 Apr 2026 14:04:24 +0000
Message-ID: <505707.patch.a5d25d004abb@nixpkgs.nixlore.dev>
In-Reply-To: <505707@nixpkgs.nixlore.dev>
References: <505707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505707/commits/a5d25d004abb0c8e341a11a03700dbd8a66510c1
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-icons/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/material-icons/package.nix b/pkgs/by-name/ma/material-icons/package.nix
index 33559df909b4..5a9f94bae8fa 100644
--- a/pkgs/by-name/ma/material-icons/package.nix
+++ b/pkgs/by-name/ma/material-icons/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   nix-update-script,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -19,17 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp font/*.ttf $out/share/fonts/truetype
-
-    mkdir -p $out/share/fonts/opentype
-    cp font/*.otf $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru.updateScript = nix-update-script { };
 
