From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] haskellPackages.jsaddle-warp: remove upstreamed patch
Date: Sat, 21 Nov 2026 12:32:27 +0000
Message-ID: <591265.patch.9f8eec0af8bb@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/9f8eec0af8bbe271720eab991c4e2b0f21e02ae5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9a3f85b16cd9..7fd7788a070b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1716,14 +1716,6 @@ with haskellLib;
   yaya-quickcheck = doJailbreak super.yaya-quickcheck;
   yaya-unsafe = doJailbreak super.yaya-unsafe;
 
-  # https://github.com/ghcjs/jsaddle/pull/165
-  jsaddle-warp = appendPatch (fetchpatch {
-    name = "add-threaded-flag";
-    url = "https://github.com/ghcjs/jsaddle/commit/71942e99e33cec69bff307e6289d2b0e714f8279.patch";
-    relative = "jsaddle-warp";
-    sha256 = "sha256-mDztKB2rktARDA2gMM+zGyavnAEAlF1Ik23Ji52tGSE";
-  }) super.jsaddle-warp;
-
   # https://github.com/fpco/http-reverse-proxy/pull/53/
   http-reverse-proxy = appendPatch (fetchpatch {
     name = "add-threaded-flag";
