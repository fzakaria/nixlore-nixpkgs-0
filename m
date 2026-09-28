From: "Nina Fromm" <nina.fromm@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dokuwiki: move from rec to finalAttrs
Date: Mon, 28 Sep 2026 09:54:00 +0000
Message-ID: <567819.patch.44037b25af32@nixpkgs.nixlore.dev>
In-Reply-To: <567819@nixpkgs.nixlore.dev>
References: <567819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567819/commits/44037b25af32fb565ab1cbde13b6a443037d4643
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokuwiki/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
index 3059ee06e05a..7b842d6306e3 100644
--- a/pkgs/by-name/do/dokuwiki/package.nix
+++ b/pkgs/by-name/do/dokuwiki/package.nix
@@ -7,14 +7,14 @@
   dokuwiki,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dokuwiki";
   version = "2026-07-14c";
 
   src = fetchFromGitHub {
     owner = "dokuwiki";
     repo = "dokuwiki";
-    rev = "release-${version}";
+    rev = "release-${finalAttrs.version}";
     sha256 = "sha256-84kMuFTWYo6Cjd6qpkZsLZoECIP9IzSrc9dX1uKMp0M=";
   };
 
@@ -49,9 +49,9 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/dokuwiki
     cp -r * $out/share/dokuwiki
-    cp ${preload} $out/share/dokuwiki/inc/preload.php
-    cp ${phpLocalConfig} $out/share/dokuwiki/conf/local.php
-    cp ${phpPluginsLocalConfig} $out/share/dokuwiki/conf/plugins.local.php
+    cp ${finalAttrs.preload} $out/share/dokuwiki/inc/preload.php
+    cp ${finalAttrs.phpLocalConfig} $out/share/dokuwiki/conf/local.php
+    cp ${finalAttrs.phpPluginsLocalConfig} $out/share/dokuwiki/conf/plugins.local.php
 
     runHook postInstall
   '';
@@ -115,4 +115,4 @@ stdenv.mkDerivation rec {
       e1mo
     ];
   };
-}
+})
