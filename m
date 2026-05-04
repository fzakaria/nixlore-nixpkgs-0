From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] haskellPackages.range: drop obsolete override
Date: Mon, 04 May 2026 09:23:49 +0000
Message-ID: <516396.patch.d0a2ca9b6d14@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/d0a2ca9b6d14c44ecbe616e04442524528061871
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5d9715f02f1f..b1b570fe293b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3103,18 +3103,6 @@ with haskellLib;
   # https://github.com/phadej/zinza/pull/28
   zinza = dontCheck super.zinza;
 
-  # doctests in 0.3.2.1 fail/infinitely loop
-  # https://github.com/robertmassaioli/range/issues/1
-  range = lib.pipe super.range [
-    (warnAfterVersion "0.3.2.1")
-    (overrideCabal {
-      version = "0.3.2.2";
-      sha256 = "sha256-BQ4WFCookJ8/kXk9mhzDaIWpun1X/gNk7bShs1vlWTg=";
-      editedCabalFile = null;
-      revision = null;
-    })
-  ];
-
   pdftotext = overrideCabal (drv: {
     jailbreak = true;
     postPatch = ''
