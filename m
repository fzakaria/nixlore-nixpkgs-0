From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: fix armv7l-linux build
Date: Sat, 29 Aug 2026 01:29:00 +0000
Message-ID: <557572.patch.cd8f9b13f0aa@nixpkgs.nixlore.dev>
In-Reply-To: <557572@nixpkgs.nixlore.dev>
References: <557572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557572/commits/cd8f9b13f0aa925ce93d3d6e224aeb2d75d82ee3
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch was merged in 4.2.
---
 pkgs/by-name/x2/x265/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index e55d07e6ae4d..4a47737d6eaa 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -58,14 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     # fix i686-linux build
     # https://bitbucket.org/multicoreware/x265_git/issues/1030
     ./fix-plt-rel.patch
-  ]
-  # TODO: remove after update to version 4.2
-  ++ lib.optionals (stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.isLinux) [
-    (fetchpatch2 {
-      url = "https://bitbucket.org/multicoreware/x265_git/commits/ddb1933598736394b646cb0f78da4a4201ffc656/raw";
-      hash = "sha256-ZH+jbVtfNJ+CwRUEgsnzyPVzajR/+4nDnUDz5RONO6c=";
-      stripLen = 1;
-    })
   ];
 
   sourceRoot = "x265_${finalAttrs.version}/source";
