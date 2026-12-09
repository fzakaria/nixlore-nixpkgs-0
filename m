From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscriptX: enable strictDeps, enable structuredAttrs
Date: Wed, 09 Dec 2026 22:41:45 +0000
Message-ID: <600065.patch.661c8537e0ec@nixpkgs.nixlore.dev>
In-Reply-To: <600065@nixpkgs.nixlore.dev>
References: <600065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600065/commits/661c8537e0ece179edc23bac31599abdce955fe0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostscript/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index f879a04b18ef..d4604f00ed61 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -58,6 +58,9 @@ let
       # ... add other fonts here
     ];
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     installPhase = ''
       mkdir "$out"
       mv -v * "$out/"
@@ -133,6 +136,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional cupsSupport cups;
 
+  strictDeps = true;
+
   preConfigure = ''
     # https://ghostscript.com/doc/current/Make.htm
     export CCAUX=$CC_FOR_BUILD
@@ -231,6 +236,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (python3.pkgs) matplotlib;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.ghostscript.com/";
     changelog = "https://ghostscript.readthedocs.io/en/gs${finalAttrs.version}/News.html";
