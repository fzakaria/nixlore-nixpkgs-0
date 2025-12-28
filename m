From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.buildFromCabalSdist: respect patches
Date: Sun, 28 Dec 2025 09:19:47 +0000
Message-ID: <474754.patch.3692288912ad@nixpkgs.nixlore.dev>
In-Reply-To: <474754@nixpkgs.nixlore.dev>
References: <474754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474754/commits/3692288912ad78200323b5358532595b2fae5f63
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 36d0fe878970..0e0eeda26ad1 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -696,7 +696,7 @@ package-set { inherit pkgs lib callPackage; } self
   buildFromCabalSdist =
     pkg:
     haskellLib.overrideSrc {
-      src = self.cabalSdist { inherit (pkg) src; };
+      src = self.cabalSdist { src = pkgs.srcOnly pkg; };
       version = pkg.version;
     } pkg;
 
