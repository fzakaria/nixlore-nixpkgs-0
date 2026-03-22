From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "calibre: fix build until #472656 lands on master"
Date: Sun, 22 Mar 2026 18:42:41 +0000
Message-ID: <502271.patch.74b43d763687@nixpkgs.nixlore.dev>
In-Reply-To: <502271@nixpkgs.nixlore.dev>
References: <502271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502271/commits/74b43d7636873033cc4aa4756da1f0e25576b8e8
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0431d32b1175dae6f471d9cea3c9fc664d9fe25d.

Staging has been merged to master, pulling in #472656.
---
 pkgs/by-name/ca/calibre/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 0f54ac6ce4e3..459863dbeb30 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -186,9 +186,6 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    # Work around #493843 until #493988 lands on master.
-    export QMAKE="${qt6.qtbase}/bin/qmake"
-
     python setup.py install --root=$out \
       --prefix=$out \
       --libdir=$out/lib \
