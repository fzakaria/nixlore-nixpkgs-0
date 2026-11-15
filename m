From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level.nix: recurse into `rPackages` and `emacsPackages` during regular eval
Date: Sun, 15 Nov 2026 09:58:34 +0000
Message-ID: <588528.patch.18aea881368a@nixpkgs.nixlore.dev>
In-Reply-To: <588528@nixpkgs.nixlore.dev>
References: <588528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588528/commits/18aea881368a6dc493c96c32135064a346d49b56
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd1d9625e36e..1fb967b454a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6669,7 +6669,6 @@ with pkgs;
     recurseIntoAttrsWith
       {
         hydra = false;
-        eval = false;
       }
       (
         callPackage ../development/r-modules {
@@ -7959,7 +7958,6 @@ with pkgs;
   # We want emacsPackages to be visible in search but not be build on hydra
   emacsPackages = recurseIntoAttrsWith {
     hydra = false;
-    eval = false;
   } emacs.pkgs;
 
   espeak = espeak-ng;
