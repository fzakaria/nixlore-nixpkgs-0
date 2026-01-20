From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] callHackageDirect: add extraCabal2nixOptions arg
Date: Tue, 20 Jan 2026 10:36:44 +0000
Message-ID: <481913.patch.9ae147b02793@nixpkgs.nixlore.dev>
In-Reply-To: <481913@nixpkgs.nixlore.dev>
References: <481913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481913/commits/9ae147b02793c8edbcb211ea599c246d2fccfbdc
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 4b66ccb6314f..40c800bfb422 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -277,18 +277,19 @@ package-set { inherit pkgs lib callPackage; } self
         revision = null;
         sha256 = null;
       },
+      extraCabal2nixOptions ? "",
     }:
     args:
     let
       pkgver = "${pkg}-${ver}";
-      firstRevision = self.callCabal2nix pkg (pkgs.fetchzip {
+      firstRevision = self.callCabal2nixWithOptions pkg (pkgs.fetchzip {
         url =
           if candidate then
             "mirror://hackage/${pkgver}/candidate/${pkgver}.tar.gz"
           else
             "mirror://hackage/${pkgver}/${pkgver}.tar.gz";
         inherit sha256;
-      }) args;
+      }) extraCabal2nixOptions args;
     in
     overrideCabal (orig: {
       revision = rev.revision;
