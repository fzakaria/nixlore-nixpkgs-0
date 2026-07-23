From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr: Fix pnpm packaging regression
Date: Thu, 23 Jul 2026 12:26:03 +0000
Message-ID: <544847.patch.c920197e1b8e@nixpkgs.nixlore.dev>
In-Reply-To: <544847@nixpkgs.nixlore.dev>
References: <544847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544847/commits/c920197e1b8e63c2310ba1ae42d703fb0fab76f4
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tdarr/common.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
index 299545175845..b6b8f298f231 100644
--- a/pkgs/tools/misc/tdarr/common.nix
+++ b/pkgs/tools/misc/tdarr/common.nix
@@ -26,6 +26,8 @@
   apprise,
   openssl,
   nixosTests,
+  pnpm_10,
+  nodejs,
 }:
 {
   pname,
@@ -54,6 +56,8 @@ let
     [
       jellyfin-ffmpeg
       mkvtoolnix
+      pnpm_10
+      nodejs
     ]
     ++ includeInPath
     # ! Handbrake is currently marked as broken on darwin
@@ -85,8 +89,6 @@ let
       "--set-default"
       "mkvpropeditPath"
       "${mkvtoolnix}/bin/mkvpropedit"
-    ]
-    ++ lib.optionals (component == "server") [
       "--set-default"
       "ccextractorPath"
       "${ccextractor}/bin/ccextractor"
@@ -143,6 +145,11 @@ stdenv.mkDerivation (finalAttrs: {
     # * exiftool-vendored checks for /usr/bin/perl existence; when missing (NixOS), it sets ignoreShebang=true which breaks spawn by using shell:true with an env lacking PATH. Since we patched the shebang, force ignoreShebang to false.
     substituteInPlace node_modules/exiftool-vendored/dist/ExifTool.js \
       --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
+
+    # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
+    rm ./runtime/pnpm
+    makeWrapper ${pnpm_10}/bin/pnpm ./runtime/pnpm \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
   '';
 
   preInstall = ''
