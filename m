From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jan: drop cuda_cudart
Date: Sat, 10 Oct 2026 08:57:24 +0000
Message-ID: <572424.patch.94aaa6175172@nixpkgs.nixlore.dev>
In-Reply-To: <572424@nixpkgs.nixlore.dev>
References: <572424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572424/commits/94aaa61751724d32342ab634fde9c3c52ba2e2d2
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ja/jan/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index ff11275295cb..48a5bbc4cb4a 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -2,9 +2,6 @@
   lib,
   appimageTools,
   fetchurl,
-  config,
-  cudaPackages,
-  cudaSupport ? config.cudaSupport,
   stdenvNoCC,
   fetchzip,
   makeWrapper,
@@ -56,8 +53,6 @@ let
       cp -r ${appimageContents}/usr/share/icons $out/share
     '';
 
-    extraPkgs = pkgs: lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
-
     inherit passthru meta;
   };
 
