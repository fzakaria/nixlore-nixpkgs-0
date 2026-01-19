From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] haskellPackages.http-date: fix strictDeps build
Date: Mon, 19 Jan 2026 23:59:53 +0000
Message-ID: <481801.patch.9f5633cdfaf0@nixpkgs.nixlore.dev>
In-Reply-To: <481801@nixpkgs.nixlore.dev>
References: <481801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481801/commits/9f5633cdfaf0fbf424cebd098c531b49da32057d
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8a9616d36aa2..2b9e6d45ec0a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -508,6 +508,9 @@ builtins.intersectAttrs super {
 
   lz4-frame-conduit = addTestToolDepends [ pkgs.lz4 ] super.lz4-frame-conduit;
 
+  # Fix strictDeps build error "could not execute: hspec-discover"
+  http-date = addTestToolDepends [ self.hspec-discover ] super.http-date;
+
   # Fix strictDeps build error "could not execute: hspec-discover"
   http-types = addTestToolDepends [ self.hspec-discover ] super.http-types;
 
