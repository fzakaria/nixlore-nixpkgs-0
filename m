From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemonsay: 1.0.0 -> 2.0.0
Date: Thu, 30 Jul 2026 06:15:38 +0000
Message-ID: <547314.patch.15b0beb60b26@nixpkgs.nixlore.dev>
In-Reply-To: <547314@nixpkgs.nixlore.dev>
References: <547314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547314/commits/15b0beb60b26de404ae0753c1a3b9caf84379f53
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor to finalAttrs pattern. Switch `rev` for `tag`. Update `installCheckPhase` test to current number of pokemon included. `mainProgram` added.
---
 pkgs/by-name/po/pokemonsay/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/po/pokemonsay/package.nix b/pkgs/by-name/po/pokemonsay/package.nix
index fc6927eeae2a..93dd54527269 100644
--- a/pkgs/by-name/po/pokemonsay/package.nix
+++ b/pkgs/by-name/po/pokemonsay/package.nix
@@ -2,32 +2,22 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
   cowsay,
   coreutils,
   findutils,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pokemonsay";
-  version = "1.0.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "HRKings";
     repo = "pokemonsay-newgenerations";
-    rev = "v${version}";
-    hash = "sha256-IDTAZmOzkUg0kLUM0oWuVbi8EwE4sEpLWrNAtq/he+g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MHR9rr/dIQF0POLHAXgd2JaIPu+QqwFbDpwSWbSsWQA=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/HRKings/pokemonsay-newgenerations/pull/5
-      name = "word-wrap-fix.patch";
-      url = "https://github.com/pbsds/pokemonsay-newgenerations/commit/7056d7ba689479a8e6c14ec000be1dfcd83afeb0.patch";
-      hash = "sha256-aqUJkyJDWArLjChxLZ4BbC6XAB53LAqARzTvEAxrFCI=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pokemonsay.sh \
       --replace-fail \
@@ -65,15 +55,17 @@ stdenvNoCC.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase = ''
     (set -x
-      test "$($out/bin/pokemonsay --list | wc -l)" -ge 891
+      test "$($out/bin/pokemonsay --list | wc -l)" -ge 992
     )
   '';
 
   meta = {
     description = "Print pokemon in the CLI! An adaptation of the classic cowsay";
+    changelog = "https://github.com/HRKings/pokemonsay-newgenerations/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/HRKings/pokemonsay-newgenerations";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "pokemonsay";
   };
-}
+})
