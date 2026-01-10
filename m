From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/68] haskellPackages.ghcup: deprecate
Date: Sat, 10 Jan 2026 16:28:45 +0000
Message-ID: <478767.patch.a415f7340b5a@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767/commits/a415f7340b5a435cc682e6d3fecc084b0b3e8691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghcup does not have a relevant use case in NixOS
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 42e30c172991..25ab9669cc34 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1635,6 +1635,11 @@ with haskellLib;
   # https://github.com/hasufell/lzma-static/pull/15
   xz = doJailbreak super.xz;
 
+  ghcup =
+    lib.throwIf pkgs.config.allowAliases
+      "ghcup cannot be used to install the haskell tool chain on NixOS because there is no compatible bindist. Please install ghc etc. via Nix. On non-NixOS systems you can use the ghcup shell installer"
+      super.ghcup;
+
   # This breaks because of version bounds, but compiles and runs fine.
   # Last commit is 5 years ago, so we likely won't get upstream fixed soon.
   # https://bitbucket.org/rvlm/hakyll-contrib-hyphenation/src/master/
