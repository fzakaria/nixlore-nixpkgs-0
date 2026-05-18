From: "EndCredits" <admin@endcredits.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trimal: Add support for building on darwin platform
Date: Mon, 18 May 2026 17:33:54 +0000
Message-ID: <521645.patch.690de090b3e6@nixpkgs.nixlore.dev>
In-Reply-To: <521645@nixpkgs.nixlore.dev>
References: <521645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521645/commits/690de090b3e6bb9c7041d80af44531b58a0dd7e2
X-GitHub-Login: EndCredits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Override the default g++ compiler to make it work on macOS which
  is using clang.

Signed-off-by: EndCredits <admin@endcredits.cc>
---
 pkgs/by-name/tr/trimal/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trimal/package.nix b/pkgs/by-name/tr/trimal/package.nix
index 80f61cd3a0f8..e66e3a25b2bb 100644
--- a/pkgs/by-name/tr/trimal/package.nix
+++ b/pkgs/by-name/tr/trimal/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
     echo Source root reset to ''${sourceRoot}
   '';
 
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}c++"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+  ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp -a trimal readal statal $out/bin
@@ -28,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tool for the automated removal of spurious sequences or poorly aligned regions from a multiple sequence alignment";
     license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     homepage = "http://trimal.cgenomics.org";
     maintainers = [ lib.maintainers.bzizou ];
   };
