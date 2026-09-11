From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] blobtools: fix cross compile
Date: Fri, 11 Sep 2026 18:46:32 +0000
Message-ID: <562365.patch.93f78aa8e585@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/93f78aa8e5852f47e2d14dfe340746dc2e6b2ab7
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/bl/blobtools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blobtools/package.nix b/pkgs/by-name/bl/blobtools/package.nix
index 3dcce0330808..ca16561e08c7 100644
--- a/pkgs/by-name/bl/blobtools/package.nix
+++ b/pkgs/by-name/bl/blobtools/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace-fail "CC=g++" "CC=c++"
+      --replace-fail "CC=g++" "CC=${stdenv.cc.targetPrefix}c++"
   '';
 
   installPhase = ''
