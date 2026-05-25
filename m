From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beon: use installFonts
Date: Mon, 25 May 2026 20:00:59 +0000
Message-ID: <524169.patch.234b53afb46c@nixpkgs.nixlore.dev>
In-Reply-To: <524169@nixpkgs.nixlore.dev>
References: <524169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524169/commits/234b53afb46c11164ca33b16b2048dd1c9cf14e3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beon/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/be/beon/package.nix b/pkgs/by-name/be/beon/package.nix
index 068ae8da78a9..e3715c8c89b0 100644
--- a/pkgs/by-name/be/beon/package.nix
+++ b/pkgs/by-name/be/beon/package.nix
@@ -4,12 +4,18 @@
   fetchFromGitHub,
   mkfontdir,
   mkfontscale,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "beon";
   version = "2024-02-26";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "noirblancrouge";
     repo = "Beon";
@@ -17,22 +23,25 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-jBLVVykHFJamOVF6GSRnQqYixqOrw5K1oV1B3sl4Zoc=";
   };
 
+  dontBuild = true;
+
   nativeBuildInputs = [
     mkfontscale
     mkfontdir
+    installFonts
   ];
 
   installPhase = ''
     runHook preInstall
-
-    install -D -v fonts/ttf/Beon-Regular.ttf $out/share/fonts/truetype/Beon-Regular.ttf
-    cd $out/share/fonts
-    mkfontdir
-    mkfontscale
-
     runHook postInstall
   '';
 
+  preInstall = "rm -r docs/proof";
+  postInstall = ''
+    mkfontdir $out/share/fonts
+    mkfontscale $out/share/fonts
+  '';
+
   meta = {
     description = "Neon stencil typeface";
     homepage = "https://noirblancrouge.com/fonts/beon-display";
