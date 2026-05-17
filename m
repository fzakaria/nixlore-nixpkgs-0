From: "Allen Du" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] haskellPackages.hasktorch: jailbreak
Date: Sun, 17 May 2026 14:03:37 +0000
Message-ID: <521260.patch.895aa19bba68@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/895aa19bba68e0df0e4a3ed35646348a50e97164
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

loosen bounds on doctest 0.25 -> 0.26. upstream changes merged
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 06c5be7a1fce..1ce9932a070d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1925,6 +1925,13 @@ with haskellLib;
   # TODO: when (likely in 25.x) Stackage bumps random to 1.3, unpin
   ihaskell-dataframe = doJailbreak super.ihaskell-dataframe;
 
+  # 2026-08-18: too strict bounds on doctest <0.25
+  # https://github.com/hasktorch/hasktorch/pull/801
+  hasktorch = lib.pipe super.hasktorch [
+    (warnAfterVersion "0.2.2.0")
+    doJailbreak
+  ];
+
   # Too strict version bounds on base
   # https://github.com/gibiansky/IHaskell/issues/1217
   ihaskell-display = doJailbreak super.ihaskell-display;
