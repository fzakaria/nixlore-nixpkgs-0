From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] haskellPackages.word8: fix strictDeps build
Date: Mon, 19 Jan 2026 23:59:52 +0000
Message-ID: <481801.patch.5caff24080d3@nixpkgs.nixlore.dev>
In-Reply-To: <481801@nixpkgs.nixlore.dev>
References: <481801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481801/commits/5caff24080d3b9058fa1cacfbe9a9753c0368ba1
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index a042d7572f93..8a9616d36aa2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -517,6 +517,9 @@ builtins.intersectAttrs super {
   # Fix strictDeps build error "could not execute: hspec-discover"
   unliftio = addTestToolDepends [ self.hspec-discover ] super.unliftio;
 
+  # Fix strictDeps build error "could not execute: hspec-discover"
+  word8 = addTestToolDepends [ self.hspec-discover ] super.word8;
+
   # Test suite requires running a database server. Testing is done upstream.
   hasql = dontCheck super.hasql;
   hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements;
