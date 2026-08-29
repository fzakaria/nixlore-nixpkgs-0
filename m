From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atril: 1.28.6 -> 1.28.7
Date: Sat, 29 Aug 2026 14:35:20 +0000
Message-ID: <557714.patch.86f565ed9c0a@nixpkgs.nixlore.dev>
In-Reply-To: <557714@nixpkgs.nixlore.dev>
References: <557714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557714/commits/86f565ed9c0a342bbe87a91fdb4121a5d095a37c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/atril/compare/v1.28.6...v1.28.7
---
 pkgs/by-name/at/atril/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/at/atril/package.nix b/pkgs/by-name/at/atril/package.nix
index 3b735d94df78..8bf75da3b900 100644
--- a/pkgs/by-name/at/atril/package.nix
+++ b/pkgs/by-name/at/atril/package.nix
@@ -12,6 +12,7 @@
   glib,
   libxml2,
   libarchive,
+  libgepub,
   libsecret,
   poppler,
   mate-desktop,
@@ -33,14 +34,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atril";
-  version = "1.28.6";
+  version = "1.28.7";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "atril";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-d5wkMsO3iR3qudL6JXmybDWkdvRgc53FFuf9S6wPEtU=";
+    hash = "sha256-fzmB3OKxbR1Wv7jVEGkDjqVxxDiKPEjyBVu9+RwW3v8=";
   };
 
   nativeBuildInputs = [
@@ -66,18 +67,17 @@ stdenv.mkDerivation (finalAttrs: {
     texlive.bin.core # for synctex, used by the pdf back-end
   ]
   ++ lib.optionals enableDjvu [ djvulibre ]
-  ++ lib.optionals enableEpub [ webkitgtk_4_1 ]
+  ++ lib.optionals enableEpub [
+    webkitgtk_4_1
+    libgepub
+  ]
   ++ lib.optionals enablePostScript [ libspectre ]
   ++ lib.optionals enableXps [ libgxps ];
 
   configureFlags =
     [ ]
     ++ lib.optionals enableDjvu [ "--enable-djvu" ]
-    ++ lib.optionals enableEpub [
-      # FIXME: We ship this with non-existent fallback mathjax-directory
-      # because `MathJax.js` is only available in MathJax 2.7.x.
-      "--enable-epub"
-    ]
+    ++ lib.optionals enableEpub [ "--enable-epub" ]
     ++ lib.optionals enablePostScript [ "--enable-ps" ]
     ++ lib.optionals enableXps [ "--enable-xps" ]
     ++ lib.optionals enableImages [ "--enable-pixbuf" ];
