From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] haskellPackages.http-types: fix strictDeps build
Date: Mon, 19 Jan 2026 23:59:51 +0000
Message-ID: <481801.patch.fad607c3a227@nixpkgs.nixlore.dev>
In-Reply-To: <481801@nixpkgs.nixlore.dev>
References: <481801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481801/commits/fad607c3a22761432b5a480d14dd7aa5bcc33fee
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 443cbf53efb7..a042d7572f93 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -508,6 +508,9 @@ builtins.intersectAttrs super {
 
   lz4-frame-conduit = addTestToolDepends [ pkgs.lz4 ] super.lz4-frame-conduit;
 
+  # Fix strictDeps build error "could not execute: hspec-discover"
+  http-types = addTestToolDepends [ self.hspec-discover ] super.http-types;
+
   # Fix strictDeps build error "could not execute: hspec-discover"
   safe-exceptions = addTestToolDepends [ self.hspec-discover ] super.safe-exceptions;
 
