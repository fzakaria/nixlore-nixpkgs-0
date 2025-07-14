From: "Victor" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tt-rss-plugin-markasread: applied patch for plugins.local
Date: Mon, 14 Jul 2025 19:34:42 +0000
Message-ID: <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
In-Reply-To: <425189@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189/commits/354a649b1d46901a5544e5ea016fb0aff7633130
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Elv1zz/ttrss_plugin-markasread/pull/8

Co-authored-by: Eric G. <e+github1690@linuxw.info>
---
 pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
index c3521711f906..6438bd76dd62 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   tt-rss,
 }:
 
@@ -12,10 +13,17 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Elv1zz";
     repo = "ttrss_plugin-markasread";
-    tag = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-IDCwlxWIchfIq4KmpCF6plFuM+BNQtDS0s8fkwwNqCQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Elv1zz/ttrss_plugin-markasread/pull/8.patch";
+      hash = "sha256-nOyjmiSB5jyfTtTK9ZsLJQwaY4Fvet9lFUD0TD1Ptk8=";
+    })
+  ];
+
   installPhase = ''
     mkdir -p $out/markasread
 
