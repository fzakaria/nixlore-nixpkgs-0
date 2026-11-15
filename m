From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] haskell.packages.ghc914.cabal-install: use semaphore-compat 2.0.1
Date: Sun, 15 Nov 2026 12:06:14 +0000
Message-ID: <588569.patch.381bb64df659@nixpkgs.nixlore.dev>
In-Reply-To: <588569@nixpkgs.nixlore.dev>
References: <588569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588569/commits/381bb64df659669bafb4694a9a5847b172f9a340
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.14.x.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 37e4431b146a..7f016607c084 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -121,7 +121,11 @@ with haskellLib;
         };
       in
       {
-        cabal-install = withNewProcess (super.cabal-install.overrideScope processOverlay);
+        cabal-install = (super.cabal-install.overrideScope processOverlay).override {
+          process = self.process_1_6_30_0;
+          # GHC 9.14 ships semaphore-compat 1.0.0, cabal-install 3.18 needs >= 2.0.1
+          semaphore-compat = self.semaphore-compat_2_0_1;
+        };
         cabal-install-solver = dontCheck (super.cabal-install-solver.overrideScope processOverlay);
       }
     )
