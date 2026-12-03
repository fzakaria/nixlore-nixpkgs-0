From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plugdata: 0.9.3-2 -> 0.9.4-test1
Date: Thu, 03 Dec 2026 20:24:27 +0000
Message-ID: <597196.patch.34095785ea1a@nixpkgs.nixlore.dev>
In-Reply-To: <597196@nixpkgs.nixlore.dev>
References: <597196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597196/commits/34095785ea1a456376e826900172666da22a47f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plugdata/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 4c98030d3bfb..8a2960cc8ca3 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -33,13 +33,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plugdata";
-  version = "0.9.3-2";
+  version = "0.9.4-test1";
 
   src = fetchFromGitHub {
     owner = "plugdata-team";
     repo = "plugdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V08xlc14JZZgmXb4Dernnt9vxWDd5l/GHMzolnmCK8Y=";
+    hash = "sha256-naypAUAKCtvw/UPpk2yUcrB3AbvzQ+CuedzVw23InEA=";
     fetchSubmodules = true;
   };
 
@@ -86,15 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # fiddle~.c prevents building with gcc15. Upstream puredata has fixed this issue,
-    # but downstream vendored Plugdata has not implemented the patch yet.
-    # This backports the patch.
-    (fetchpatch2 {
-      url = "https://github.com/pure-data/pure-data/commit/95e4105bc1044cbbcbbbcc369480a77c298d7475.patch";
-      hash = "sha256-siwtizmlAS6fTOE1t+VvDKm1F14YquVlt2QAOKOGX2c=";
-      stripLen = 1;
-      extraPrefix = "Libraries/pure-data/";
-    })
   ];
 
   postPatch = ''
