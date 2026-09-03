From: "Parampal Singh" <singhparampal97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] but: replace use of concatMap with map
Date: Thu, 03 Sep 2026 23:45:31 +0000
Message-ID: <559701.patch.d1cbcea1d619@nixpkgs.nixlore.dev>
In-Reply-To: <559701@nixpkgs.nixlore.dev>
References: <559701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559701/commits/d1cbcea1d61923212195d4b1fa819578faf6450f
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/bu/but/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
index 0cf278ca6063..860f6639c1ea 100644
--- a/pkgs/by-name/bu/but/package.nix
+++ b/pkgs/by-name/bu/but/package.nix
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "-p"
     "but"
   ];
-  checkFlags = lib.concatMap (t: [ "--skip=${t}" ]) [
+  checkFlags = lib.map (t: "--skip=${t}") [
     # TUI SVG snapshots resolve the system file-opener (xdg-open → desktop
     # associations; e.g. Thunar on Xfce) instead of upstream's fixture opener.
     "command::legacy::status::tui::tests::open_tests::"
