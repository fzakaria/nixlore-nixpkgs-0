From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] haskellPackages.doctest-parallel: drop released patches
Date: Sun, 15 Mar 2026 12:55:36 +0000
Message-ID: <500056.patch.1f55b03b1661@nixpkgs.nixlore.dev>
In-Reply-To: <500056@nixpkgs.nixlore.dev>
References: <500056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500056/commits/1f55b03b166166032336bc5d94c92fac177be3c4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fec72e288238..c02f802d36f6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1200,20 +1200,6 @@ with haskellLib;
   # https://github.com/ndmitchell/shake/issues/804
   shake = dontCheck super.shake;
 
-  # https://github.com/martijnbastiaan/doctest-parallel/pull/99
-  doctest-parallel = lib.pipe super.doctest-parallel [
-    (appendPatch (fetchpatch {
-      name = "ghc-9.14-fixes";
-      url = "https://github.com/martijnbastiaan/doctest-parallel/commit/f3a40202ef8d2d4927dae706bf89f11b2800202d.patch";
-      sha256 = "sha256-mKF/hpMXWq5meiBHNbIKAz6c33DWE7zzHkS+Hgl5uX4";
-    }))
-    (overrideCabal (drv: {
-      # Revision change is not present in PR target branch
-      editedCabalFile = null;
-      revision = null;
-    }))
-  ];
-
   # https://github.com/nushio3/doctest-prop/issues/1
   doctest-prop = dontCheck super.doctest-prop;
 
