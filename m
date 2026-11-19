From: "KeksNino" <KeksNino@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equibop: remove unnecessary replace-fail lines
Date: Thu, 19 Nov 2026 20:37:57 +0000
Message-ID: <590586.patch.df5c56c227d9@nixpkgs.nixlore.dev>
In-Reply-To: <590586@nixpkgs.nixlore.dev>
References: <590586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590586/commits/df5c56c227d9d91aae8082da7f57197b5426f07d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9594e3b4c0c32d7c516a3673719bbc4cf19e42ab)
---
 pkgs/by-name/eq/equibop/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 3e58e8822b18..5b91177818d2 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -38,10 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     # disable auto updates
     substituteInPlace src/main/updater.ts \
       --replace-fail 'const isOutdated = autoUpdater.checkForUpdates().then(res => Boolean(res?.isUpdateAvailable));' 'const isOutdated = false;'
-
-    # Don't copy arrpc into app.asar
-    substituteInPlace package.json \
-      --replace-fail '"static",' '"static", "!static/dist/arrpc*",'
   '';
 
   node-modules = callPackage ./node-modules.nix { equibop = finalAttrs.finalPackage; }; # helps when the parent package is overidden
