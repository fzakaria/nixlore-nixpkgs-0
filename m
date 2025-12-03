From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ansifilter: no with lib; in meta
Date: Wed, 03 Dec 2025 09:49:59 +0000
Message-ID: <467425.patch.3a6e668436f5@nixpkgs.nixlore.dev>
In-Reply-To: <467425@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425/commits/3a6e668436f5ba3d3ab4afc6e263ed44fab65139
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 1d56a89594f4..29dcdd7026cd 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     "conf_dir=/etc/ansifilter"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to convert ANSI to other formats";
     mainProgram = "ansifilter";
     longDescription = ''
@@ -40,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
       (HTML, TeX, LaTeX, RTF, Pango or BBCode)
     '';
     homepage = "http://www.andre-simon.de/doku/ansifilter/en/ansifilter.html";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
