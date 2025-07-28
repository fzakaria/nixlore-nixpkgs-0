From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] haskellPackages.tasty-quickcheck: break infinite recursion
Date: Mon, 28 Jul 2025 23:02:06 +0000
Message-ID: <429212.patch.aec929e765b3@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/aec929e765b389ee2b2ad125c7cd69960a4a6054
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4e95a1b80346..8beaa354918a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -502,6 +502,15 @@ with haskellLib;
     })
   ] super.gitit;
 
+  # Cut off infinite recursion via test suites:
+  #
+  #   tasty-quickcheck-0.11.1 (test) -> regex-tdfa-1.3.2.4 (test) -> doctest-parallel-0.4
+  #   -> ghc-exactprint-1.10.0.0 -> extra-1.8 -> quickcheck-instances-0.3.33 (test)
+  #   -> uuid-types-1.0.6 (test) -> tasty-quickcheck-0.11.1
+  #
+  # tasty-quickcheck is probably the least risky test suite to disable.
+  tasty-quickcheck = dontCheck super.tasty-quickcheck;
+
   # https://github.com/schuelermine/ret/issues/3
   ret = doJailbreak super.ret; # base < 4.19
 
