From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: Do not build in Hydra
Date: Sun, 12 Jul 2026 00:51:11 +0000
Message-ID: <540914.patch.2259c901d796@nixpkgs.nixlore.dev>
In-Reply-To: <540914@nixpkgs.nixlore.dev>
References: <540914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540914/commits/2259c901d7961c9adcb0007351866ba209219ab8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading from the cache is basically the same
building anyways, no reason to build on Hydra TBH.

(cherry picked from commit a75da8d0dcc8a960c1d352290bdda9962e2c8fea)
---
 pkgs/by-name/ty/typst/build-universe-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typst/build-universe-package.nix b/pkgs/by-name/ty/typst/build-universe-package.nix
index a7628f6412dd..af1e0cf4dbe3 100644
--- a/pkgs/by-name/ty/typst/build-universe-package.nix
+++ b/pkgs/by-name/ty/typst/build-universe-package.nix
@@ -45,6 +45,8 @@ lib.extendMkDerivation {
           RossSmyth
         ];
         license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) license;
+        # Sending a bunch of trivial jobs to Hydra is not that great.
+        hydraPlatforms = [ ];
       }
       // lib.optionalAttrs (homepage != null) { inherit homepage; };
     };
