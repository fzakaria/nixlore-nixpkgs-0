From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] data/fonts/gdouros: use installFonts
Date: Mon, 18 May 2026 15:52:09 +0000
Message-ID: <521626.patch.bcab0f4fb97d@nixpkgs.nixlore.dev>
In-Reply-To: <521626@nixpkgs.nixlore.dev>
References: <521626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521626/commits/bcab0f4fb97d00a15714f4b832f8c4696cf90bb6
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/gdouros/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index d6244752efec..2f369570312b 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -70,7 +71,7 @@ let
       hash,
       description,
     }:
-    stdenvNoCC.mkDerivation rec {
+    stdenvNoCC.mkDerivation {
       inherit pname version;
 
       src = fetchzip {
@@ -79,14 +80,10 @@ let
         inherit hash;
       };
 
-      installPhase = ''
-        runHook preInstall
+      nativeBuildInputs = [ installFonts ];
 
-        mkdir -p $out/share/{fonts/opentype,doc/${pname}}
-        mv *.otf                -t "$out/share/fonts/opentype"
-        mv *.{odt,ods,pdf,xlsx}       -t "$out/share/doc/${pname}"  || true  # install docs if any
-
-        runHook postInstall
+      postInstall = ''
+        install -Dm644 *.{odt,ods,pdf,xlsx} -t "$out/share/doc/${pname}" || true  # install docs if any
       '';
 
       meta = {
