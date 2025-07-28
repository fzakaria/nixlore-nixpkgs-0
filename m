From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] haskellPackages.pandoc: drop released patches and re-enable tests
Date: Mon, 28 Jul 2025 23:02:13 +0000
Message-ID: <429212.patch.889550ec90da@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/889550ec90da8e0e37569c4996fc681e27aaa96c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 23 -------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a148957b80c5..2f7523de8941 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3010,35 +3010,12 @@ with haskellLib;
   # jailbreak to allow deepseq >= 1.5, https://github.com/jumper149/blucontrol/issues/3
   blucontrol = doJailbreak super.blucontrol;
 
-  pandoc = lib.pipe super.pandoc [
-    dontCheck # test errors in "jats-writer" possibly fixed in newer release
-    # Test output changes with newer version of texmath
-    (appendPatch (fetchpatch {
-      name = "jats:update-for-texmath";
-      url = "https://github.com/jgm/pandoc/commit/e2a0cc9ddaf9e7d35cbd3c76f37e39737a79c2bf.patch";
-      sha256 = "sha256-qA9mfYS/VhWwYbB9yu7wbHwozz3cqequ361PxkbAt08=";
-      includes = [ "test/*" ];
-    }))
-    (appendPatch (fetchpatch {
-      name = "jats:update-for-mathml";
-      url = "https://github.com/jgm/pandoc/commit/4ba0bac5c118da4da1d44e3bbb38d7c7aef19e3b.patch";
-      sha256 = "sha256-ayRKeCqYKgZVA826xgAXxGhttm0Gx4ZrIRJlFlXPKhw=";
-    }))
-    (appendPatch (fetchpatch {
-      name = "jats:use-texmath-0.12.10.1";
-      url = "https://github.com/jgm/pandoc/commit/d3d5366e5197330e035f9f1700929c9b5a24d532.patch";
-      sha256 = "sha256-skG7LbKl4ypVnEYA9xMtDbUmHrjuXWfuchV8iMn8Yy0=";
-      includes = [ "test/*" ];
-    }))
-  ];
-
   HList = lib.pipe super.HList [
     # Fixes syntax error in tests
     (appendPatch (fetchpatch {
       url = "https://bitbucket.org/HList/hlist/commits/e688f11d7432c812c2b238464401a86f588f81e1/raw";
       sha256 = "sha256-XIBIrR2MFmhKaocZJ4p57CgmAaFmMU5Z5a0rk2CjIcM=";
     }))
-
   ];
 
   # 2025-04-09: jailbreak to allow hedgehog >= 1.5
