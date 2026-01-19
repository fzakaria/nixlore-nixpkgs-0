From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] haskellPackages.unliftio: fix build with `strictDeps`
Date: Mon, 19 Jan 2026 23:59:49 +0000
Message-ID: <481801.patch.eccf0f6e119c@nixpkgs.nixlore.dev>
In-Reply-To: <481801@nixpkgs.nixlore.dev>
References: <481801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481801/commits/eccf0f6e119c3521064b9c207718129ffa3f2eda
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e551dd77afde..b4c36a650736 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -511,6 +511,9 @@ builtins.intersectAttrs super {
   # Fix strictDeps build error "could not execute: hspec-discover"
   safe-exceptions = addTestToolDepends [ self.hspec-discover ] super.safe-exceptions;
 
+  # Fix strictDeps build error "could not execute: hspec-discover"
+  unliftio = addTestToolDepends [ self.hspec-discover ] super.unliftio;
+
   # Test suite requires running a database server. Testing is done upstream.
   hasql = dontCheck super.hasql;
   hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements;
