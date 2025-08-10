From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc.910.ghc-typelits-natnormalise: jailbreak and patch tests
Date: Sun, 10 Aug 2025 12:21:11 +0000
Message-ID: <432513.patch.2bfc888eaaee@nixpkgs.nixlore.dev>
In-Reply-To: <432513@nixpkgs.nixlore.dev>
References: <432513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432513/commits/2bfc888eaaeec18e87c0093bba968a628bac2720
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.10.x.nix          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 6a5a0b61cf5b..11f334d3e922 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -83,6 +83,14 @@ in
   ormolu = doDistribute self.ormolu_0_7_7_0;
   stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
 
+  # 2025-08-10: Tests fail, but fix is not released yet https://github.com/clash-lang/ghc-typelits-natnormalise/issues/89
+  ghc-typelits-natnormalise = appendPatch (pkgs.fetchpatch {
+    name = "ghc-typelits-natnormalise-0.7.11-test-fix.patch";
+    url = "https://github.com/clash-lang/ghc-typelits-natnormalise/commit/a133c7e4dc38834e0cd913eeb7a10d501642dc26.patch";
+    sha256 = "sha256-HqGLrbIcLJ8DP0Qe1jU4p4Tt8bykOd7qqskdNwXVcPs=";
+    includes = [ "tests/ErrorTests.hs" ];
+  }) (doJailbreak (doDistribute super.ghc-typelits-natnormalise_0_7_11));
+
   #
   # Jailbreaks
   #
