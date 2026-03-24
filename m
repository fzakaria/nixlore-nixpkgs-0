From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-branchless: fix fetchCargoVendor path
Date: Tue, 24 Mar 2026 13:29:29 +0000
Message-ID: <503055.patch.bdcd45a03ae3@nixpkgs.nixlore.dev>
In-Reply-To: <503055@nixpkgs.nixlore.dev>
References: <503055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503055/commits/bdcd45a03ae3c137d9e010ea5c6fde78bd37bf89
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#387337 changed the directory layout of `cargoDeps` such that the
vendored dependencies are split by dependency source
(e.g., `source-git-0`, `source-git-1`, `source-registry-0`).
---
 pkgs/by-name/gi/git-branchless/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 5f0b860f9ff1..3d3e71250e5c 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # - https://github.com/facebook/sapling/commit/9e27acb84605079bf4e305afb637a4d6801831ac
   postPatch = ''
     (
-      cd ../git-branchless-*-vendor/esl01-indexedlog-*/
+      cd $cargoDepsCopy/*/esl01-indexedlog-*/
       patch -p1 < ${./fix-esl01-indexedlog-for-rust-1_89.patch}
     )
   '';
