From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] haskellPackages.statistics: allow building with doctest >= 0.24
Date: Thu, 31 Jul 2025 10:49:24 +0000
Message-ID: <429810.patch.baa0521980c4@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/baa0521980c423be7a8de06d18757ef4af4d22f0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dba94d81690f..a792c64b409c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2706,6 +2706,10 @@ with haskellLib;
   # https://github.com/tweag/webauthn/issues/166
   webauthn = dontCheck super.webauthn;
 
+  # Allow doctest >= 0.24
+  # https://github.com/haskell/statistics/issues/222
+  statistics = doJailbreak super.statistics;
+
   # calls ghc in tests
   # https://github.com/brandonchinn178/tasty-autocollect/issues/54
   tasty-autocollect = dontCheck super.tasty-autocollect;
