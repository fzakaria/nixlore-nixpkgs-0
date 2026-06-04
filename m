From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dinish: use installFonts
Date: Thu, 04 Jun 2026 23:08:07 +0000
Message-ID: <528161.patch.296ad551a9de@nixpkgs.nixlore.dev>
In-Reply-To: <528161@nixpkgs.nixlore.dev>
References: <528161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528161/commits/296ad551a9ded730c7d5284160eaff7ab1f425c3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinish/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
index 15d04fb41e95..5fea99823b7f 100644
--- a/pkgs/by-name/di/dinish/package.nix
+++ b/pkgs/by-name/di/dinish/package.nix
@@ -2,36 +2,31 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
   nix-update-script,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dinish";
   version = "4.007";
 
   src = fetchzip {
-    url = "https://github.com/playbeing/dinish/releases/download/v${version}/dinish-ttf.zip";
+    url = "https://github.com/playbeing/dinish/releases/download/v${finalAttrs.version}/dinish-ttf.zip";
     stripRoot = false;
     hash = "sha256-u/AYA9/8piZ6hz4XD3uSruOM0deeXQ5Gb0N/8rlDiP0=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/playbeing/dinish";
-    changelog = "https://github.com/playbeing/dinish/blob/v${version}/FONTLOG.txt";
+    changelog = "https://github.com/playbeing/dinish/blob/v${finalAttrs.version}/FONTLOG.txt";
     description = "Modern computer font inspired by DIN 1451";
     longDescription = "DINish is one of many modern computer fonts that were inspired by the lettering of the German Autobahn road signs. It is professionally designed, and usable for body text and captions, even spreadsheets. Its unadorned style is easy to read, and although it is close to a century old maintains a fresh look.";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ vji ];
   };
-}
+})
