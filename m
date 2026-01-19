From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] haskellPackages.hspec-wai: fix strictDeps build
Date: Mon, 19 Jan 2026 23:59:54 +0000
Message-ID: <481801.patch.3f7b76484080@nixpkgs.nixlore.dev>
In-Reply-To: <481801@nixpkgs.nixlore.dev>
References: <481801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481801/commits/3f7b76484080a64df5ac4496245586a6c254028a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2b9e6d45ec0a..ef6162d88b64 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -508,6 +508,9 @@ builtins.intersectAttrs super {
 
   lz4-frame-conduit = addTestToolDepends [ pkgs.lz4 ] super.lz4-frame-conduit;
 
+  # Fix strictDeps build error "could not execute: hspec-discover"
+  hspec-wai = addTestToolDepends [ self.hspec-discover ] super.hspec-wai;
+
   # Fix strictDeps build error "could not execute: hspec-discover"
   http-date = addTestToolDepends [ self.hspec-discover ] super.http-date;
 
