From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lohit-fonts: use installFonts
Date: Mon, 18 May 2026 15:52:08 +0000
Message-ID: <521626.patch.3a32efc2eaa2@nixpkgs.nixlore.dev>
In-Reply-To: <521626@nixpkgs.nixlore.dev>
References: <521626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521626/commits/3a32efc2eaa2014fe86c6a24b8e7baab98327ac1
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/lohit-fonts/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/fonts/lohit-fonts/default.nix b/pkgs/data/fonts/lohit-fonts/default.nix
index 58c83ec56640..a73ebe717dd7 100644
--- a/pkgs/data/fonts/lohit-fonts/default.nix
+++ b/pkgs/data/fonts/lohit-fonts/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 let
   fonts = {
@@ -110,19 +111,13 @@ let
         inherit hash;
       };
 
-      installPhase = ''
-        runHook preInstall
+      nativeBuildInputs = [
+        installFonts
+      ];
 
-        mkdir -p $out/share/fonts/truetype
-        cp -v *.ttf $out/share/fonts/truetype/
-
-        mkdir -p $out/etc/fonts/conf.d
-        cp -v *.conf $out/etc/fonts/conf.d
-
-        mkdir -p "$out/share/doc/lohit-${pname}"
-        cp -v ChangeLog* COPYRIGHT* "$out/share/doc/lohit-${pname}/"
-
-        runHook postInstall
+      postInstall = ''
+        install -Dm644 *.conf -t $out/etc/fonts/conf.d
+        install -Dm644 ChangeLog* COPYRIGHT* -t "$out/share/doc/lohit-${pname}/"
       '';
 
       meta = {
