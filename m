From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoprefixer: revert prune non-prod deps before install
Date: Tue, 03 Nov 2026 13:51:36 +0000
Message-ID: <582691.patch.35c5b7cacbe5@nixpkgs.nixlore.dev>
In-Reply-To: <582691@nixpkgs.nixlore.dev>
References: <582691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582691/commits/35c5b7cacbe584b8ffb1d691737d0c6068d84e30
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 11e79fdafd9ec26e97fb5f8c95545372db2fa4e8.
---
 pkgs/by-name/au/autoprefixer/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
index 7e1a90dfaf53..d84c4dce6776 100644
--- a/pkgs/by-name/au/autoprefixer/package.nix
+++ b/pkgs/by-name/au/autoprefixer/package.nix
@@ -36,11 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    CI=true pnpm prune --prod --ignore-scripts
-    # Clean up broken symlinks left behind by `pnpm prune`
-    # https://github.com/pnpm/pnpm/issues/3645
-    find node_modules -xtype l -delete
-
     mkdir $out
     mv bin/ $out
     mv lib/ $out
