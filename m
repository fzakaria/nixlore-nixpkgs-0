From: "Noah Biewesch" <dev@noahbiewesch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.bench: jailbreak for optparse-applicative 0.19
Date: Fri, 04 Dec 2026 22:32:10 +0000
Message-ID: <597702.patch.b93834733345@nixpkgs.nixlore.dev>
In-Reply-To: <597702@nixpkgs.nixlore.dev>
References: <597702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597702/commits/b938347333456ecc64854bb77e3c00ec42524418
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 448bc7325527..39b30d6d82ea 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1624,6 +1624,10 @@ with haskellLib;
   # Patch from https://github.com/gtk2hs/gtk2hs/pull/349
   glib = appendPatches [ ./patches/glib-support-rts-at-least-9.12.3-and-9.14.patch ] super.glib;
 
+  # Too strict upper bound on optparse-applicative (<0.19)
+  # https://github.com/Gabriella439/bench/pull/55
+  bench = doJailbreak super.bench;
+
   # Too strict upper bound on tasty-hedgehog (<1.5)
   # https://github.com/typeclasses/ascii-predicates/pull/1
   ascii-predicates = doJailbreak super.ascii-predicates;
