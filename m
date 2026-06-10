From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskellPackages.hw-prim: drop obsolete jailbreak
Date: Wed, 10 Jun 2026 09:03:00 +0000
Message-ID: <530271.patch.117625921fd5@nixpkgs.nixlore.dev>
In-Reply-To: <530271@nixpkgs.nixlore.dev>
References: <530271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530271/commits/117625921fd5cda9473796a41135435fa2c3bb1e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 15e685c9e8fa..61fc058fa2c3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2126,13 +2126,6 @@ with haskellLib;
   # https://github.com/haskell-works/hw-string-parse/issues/43
   hw-string-parse = doJailbreak super.hw-string-parse;
 
-  # 2026-05-18: allow QuickCheck 2.16
-  # https://github.com/haskell-works/hw-prim/issues/150
-  hw-prim = lib.pipe super.hw-prim [
-    (warnAfterVersion "0.6.3.2")
-    doJailbreak
-  ];
-
   # 2026-06-10: pin validation to < 1.2 due to breaking API changes affecting geojson
   validation = super.validation_1_1_5;
 
