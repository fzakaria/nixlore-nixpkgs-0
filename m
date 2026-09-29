From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ttf-bitstream-vera: add update script
Date: Tue, 29 Sep 2026 09:36:26 +0000
Message-ID: <568192.patch.250fbd5f65e9@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192/commits/250fbd5f65e9b63a37307d7a8b68d6a6fe97bf31
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-bitstream-vera/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
index 22e566f0f7df..a4e759f1e852 100644
--- a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
+++ b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   installFonts,
+  gnome,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -16,6 +17,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installFonts ];
 
+  passthru.updateScript = gnome.updateScript {
+    packageName = "ttf-bitstream-vera";
+  };
+
   meta = {
     description = "Typeface superfamily based on Bitstream Prima";
     downloadPage = "https://download.gnome.org/sources/ttf-bitstream-vera/";
