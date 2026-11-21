From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] haskell.packages.ghc914.haskell-debugger: drop obsolete override
Date: Sat, 21 Nov 2026 12:31:34 +0000
Message-ID: <591265.patch.2912895d379f@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/2912895d379f77cd6dbc5bde500b6fd1e31e781b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bb5edf5a0264..446291f33053 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -233,19 +233,6 @@ with haskellLib;
     ];
   }) super.lsp-test;
 
-  haskell-debugger = lib.pipe super.haskell-debugger [
-    (warnAfterVersion "0.13.1.0")
-    (overrideSrc {
-      version = "0.14.0.0";
-      src = pkgs.fetchFromGitHub {
-        owner = "well-typed";
-        repo = "haskell-debugger";
-        rev = "v0.14.0.0";
-        hash = "sha256-2rnFKNogbFJzos3oKfMCI2IFEP3adCb5XFj2nw/BECc";
-      };
-    })
-  ];
-
   #######################################
   ### HASKELL-LANGUAGE-SERVER SECTION ###
   #######################################
