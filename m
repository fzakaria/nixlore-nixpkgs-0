From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] haskellPackages.scgrep: skip broken test suite
Date: Sun, 15 Mar 2026 12:55:43 +0000
Message-ID: <500056.patch.c3ed117150e4@nixpkgs.nixlore.dev>
In-Reply-To: <500056@nixpkgs.nixlore.dev>
References: <500056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500056/commits/c3ed117150e4dc34c37eeafc5ea5f3d68d67e3f8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e14d6165deb3..6606907d9524 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -105,6 +105,11 @@ builtins.intersectAttrs super {
   # ghcide-bench tests need network
   ghcide-bench = dontCheck super.ghcide-bench;
 
+  # Test suite scredit-test uses `cabal run`.
+  screp = overrideCabal {
+    testTargets = [ "screp-test" ];
+  } super.screp;
+
   # 2023-04-01: TODO: Either reenable at least some tests or remove the preCheck override
   ghcide = overrideCabal (drv: {
     # tests depend on executable
