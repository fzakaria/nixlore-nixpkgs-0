From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.niv: remove upstreamed patches
Date: Mon, 28 Sep 2026 19:47:32 +0000
Message-ID: <567995.patch.f6e7a39f0f8a@nixpkgs.nixlore.dev>
In-Reply-To: <567995@nixpkgs.nixlore.dev>
References: <567995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567995/commits/f6e7a39f0f8af5cad33880188804379747b11aaf
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 250ef3be7cc8..fc227ecfa3b8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2742,21 +2742,6 @@ with haskellLib;
     libraryToolDepends = (drv.libraryToolDepends or [ ]) ++ [ pkgs.buildPackages.git ];
   }) super.kmonad;
 
-  # 2024-01-24: support optparse-applicative 0.18
-  niv = appendPatches [
-    (fetchpatch {
-      # needed for the following patch to apply
-      url = "https://github.com/nmattia/niv/commit/7b76374b2b44152bfbf41fcb60162c2ce9182e7a.patch";
-      includes = [ "src/*" ];
-      hash = "sha256-3xG+GD6fUCGgi2EgS7WUpjfn6gvc2JurJcIrnyy4ys8=";
-    })
-    (fetchpatch {
-      # Update to optparse-applicative 0.18
-      url = "https://github.com/nmattia/niv/commit/290965abaa02be33b601032d850c588a6bafb1a5.patch";
-      hash = "sha256-YxUdv4r/Fx+8YxHhqEuS9uZR1XKzVCPrLmj5+AY5GRA=";
-    })
-  ] super.niv;
-
   # 2024-03-25: HSH broken because of the unix-2.8.0.0 breaking change
   HSH = appendPatches [ ./patches/HSH-unix-openFd.patch ] super.HSH;
 
