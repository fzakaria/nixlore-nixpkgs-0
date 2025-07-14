From: "Victor" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] code cleanup from PR comments
Date: Mon, 14 Jul 2025 19:34:41 +0000
Message-ID: <425189.patch.01b94df98328@nixpkgs.nixlore.dev>
In-Reply-To: <425189@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189/commits/01b94df98328ebff837426e13bc068632ad65a10
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 .../tt/tt-rss-plugin-markasread/package.nix      | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
index a26e4406564b..c3521711f906 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
@@ -5,15 +5,15 @@
   tt-rss,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tt-rss-plugin-markasread";
-  version = "unstable-2022-07-05";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "Elv1zz";
     repo = "ttrss_plugin-markasread";
-    rev = "7aa64334689869320ff9635e05221705b4ad136b";
-    sha256 = "sha256-IDCwlxWIchfIq4KmpCF6plFuM+BNQtDS0s8fkwwNqCQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-IDCwlxWIchfIq4KmpCF6plFuM+BNQtDS0s8fkwwNqCQ=";
   };
 
   installPhase = ''
@@ -22,16 +22,16 @@ stdenv.mkDerivation {
     cp init.php markasread.css markasread.js *.png $out/markasread/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Google Reader like 'Mark as read' checkbox for Tiny Tiny RSS";
     longDescription = ''
       This plugin for Tiny Tiny RSS (tt-rss) adds a checkbox in the article
       footer to mark an article as read and unread just like in discontinued
       Google Reader.
     '';
-    license = licenses.free; # No explicit license found in repository
+    license = lib.licenses.unfree; # No explicit license found in repository
     homepage = "https://github.com/Elv1zz/ttrss_plugin-markasread";
-    maintainers = with maintainers; [ lostmsu ];
+    maintainers = with lib.maintainers; [ lostmsu ];
     inherit (tt-rss.meta) platforms;
   };
-}
+})
