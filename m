From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] haskellPackages.calligraphy: drop old patches
Date: Sat, 21 Nov 2026 12:32:40 +0000
Message-ID: <591265.patch.6a10c4e3ad11@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6a10c4e3ad118b0a108b92e2307de71dd617c1c7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.1.9 contains these patches.
---
 .../haskell-modules/configuration-common.nix       | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4643bdff46de..226aebfd7633 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2109,20 +2109,6 @@ with haskellLib;
   # Too strict bound on hspec (<2.11)
   utf8-light = doJailbreak super.utf8-light;
 
-  calligraphy = appendPatches [
-    (fetchpatch {
-      name = "support-ghc-912.patch";
-      url = "https://github.com/jonascarpay/calligraphy/commit/c9460275cad58e98be590a4fe5d257722703ed7f.patch";
-      hash = "sha256-xxzOA6UlENKH000YYA1Hfkaov0Osc/lNb6Zw8IKd5U4=";
-    })
-    (fetchpatch {
-      name = "support-ghc-914.patch";
-      url = "https://github.com/jonascarpay/calligraphy/commit/546980f7eeeb2a3f34f56d6db0e2235aec09d683.patch";
-      includes = [ "src/*" ];
-      hash = "sha256-1WGvlxjimPTib9Ww9XRwkEERqUKQe9iFyIaHm6sjqfA=";
-    })
-  ] super.calligraphy;
-
   # BSON defaults to requiring network instead of network-bsd which is
   # required nowadays: https://github.com/mongodb-haskell/bson/issues/26
   bson = appendConfigureFlag "-f-_old_network" (
