From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinycc: fetchFromRepoOrCz -> fetchgit
Date: Thu, 24 Sep 2026 04:19:18 +0000
Message-ID: <566388.patch.943b2d6bd9a0@nixpkgs.nixlore.dev>
In-Reply-To: <566388@nixpkgs.nixlore.dev>
References: <566388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566388/commits/943b2d6bd9a02a3e7420a17c35c2dc3331a4828d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repo.or.cz blocks even the static archive endpoints with anubis, which
makes this effectively impossible to download without a browser. we thus
switch to the git endpoint, which has no such restriction.
---
 pkgs/by-name/ti/tinycc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinycc/package.nix b/pkgs/by-name/ti/tinycc/package.nix
index fbcc308d9eea..6e7c36c2511b 100644
--- a/pkgs/by-name/ti/tinycc/package.nix
+++ b/pkgs/by-name/ti/tinycc/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   copyPkgconfigItems,
-  fetchFromRepoOrCz,
+  fetchgit,
   makePkgconfigItem,
   apple-sdk,
   perl,
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  src = fetchFromRepoOrCz {
-    repo = "tinycc";
+  src = fetchgit {
+    url = "git://repo.or.cz/tinycc.git";
     rev = "f6385c05308f715bdd2c06336801193a21d69b50";
     hash = "sha256-tO3N+NplYy8QUOC2N3x0CO5Ui75j9bQzLSZQF1HQyhY=";
   };
