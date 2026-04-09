From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freac: add VZstless as maintainer
Date: Thu, 09 Apr 2026 02:46:27 +0000
Message-ID: <508159.patch.cf7ad36410ab@nixpkgs.nixlore.dev>
In-Reply-To: <508159@nixpkgs.nixlore.dev>
References: <508159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508159/commits/cf7ad36410ab9bba1442037659508e1fdaf5336c
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freac/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
index ce322a272121..c323a26a836c 100644
--- a/pkgs/by-name/fr/freac/package.nix
+++ b/pkgs/by-name/fr/freac/package.nix
@@ -7,6 +7,7 @@
   smooth,
   systemd,
   wrapGAppsHook3,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "enzo1982";
     repo = "freac";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-bHoRxxhSM7ipRkiBG7hEa1Iw8Z3tOHQ/atngC/3X1a4=";
   };
 
@@ -31,10 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
     "prefix=$(out)"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Audio converter and CD ripper with support for various popular formats and encoders";
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.freac.org/";
+    downloadPage = "https://www.freac.org/downloads-mainmenu-33";
+    changelog = "https://github.com/enzo1982/freac/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "freac";
   };
 })
