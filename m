From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-plugins: fix build options
Date: Wed, 26 Nov 2025 12:25:16 +0000
Message-ID: <465236.patch.dcb8c748d6ac@nixpkgs.nixlore.dev>
In-Reply-To: <465236@nixpkgs.nixlore.dev>
References: <465236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465236/commits/dcb8c748d6ac5ceb895c3bdbee8e13d6bf99724a
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-plugins/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
index 74e7d342c63c..796765172b8e 100644
--- a/pkgs/by-name/ls/lsp-plugins/package.nix
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     "ETCDIR=${placeholder "out"}/etc"
     "PREFIX=${placeholder "out"}"
     "SHAREDDIR=${placeholder "out"}/share"
-    "SUB_FEATURES=${lib.concatStringsSep " " subFeatures}"
   ];
 
   env.NIX_CFLAGS_COMPILE = "-DLSP_NO_EXPERIMENTAL";
@@ -89,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    make $makeFlags config
+    make $makeFlags config SUB_FEATURES="${lib.concatStringsSep " " subFeatures}"
 
     runHook postConfigure
   '';
