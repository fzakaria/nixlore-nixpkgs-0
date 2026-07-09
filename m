From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taffybar: preserve downstream overrides by setting ? defaults for haskellPackages.taffybar and ghcWithPackages
Date: Thu, 09 Jul 2026 20:49:58 +0000
Message-ID: <540104.patch.02baccb66ab5@nixpkgs.nixlore.dev>
In-Reply-To: <540104@nixpkgs.nixlore.dev>
References: <540104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540104/commits/02baccb66ab55afa6330bd09f1e43cf24b6dcc9a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/taffybar/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix                        | 4 +---
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
index 97da6cede96e..d1e8b1fdc3da 100644
--- a/pkgs/applications/window-managers/taffybar/default.nix
+++ b/pkgs/applications/window-managers/taffybar/default.nix
@@ -1,7 +1,8 @@
 {
   stdenv,
-  ghcWithPackages,
-  taffybar,
+  haskellPackages,
+  ghcWithPackages ? haskellPackages.ghcWithPackages,
+  taffybar-unwrapped ? haskellPackages.taffybar,
   makeWrapper,
   packages ? (x: [ ]),
 }:
@@ -17,7 +18,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "taffybar-with-packages";
-  inherit (taffybar) version;
+  inherit (taffybar-unwrapped) version;
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -36,5 +37,5 @@ stdenv.mkDerivation {
   buildInputs = [ taffybarEnv ];
   shellHook = "eval $(egrep ^export ${taffybarEnv}/bin/ghc)";
 
-  inherit (taffybar) meta;
+  inherit (taffybar-unwrapped) meta;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00c7d1d8dc99..ca72ccd6ee35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9317,9 +9317,7 @@ with pkgs;
     # customConfig = builtins.readFile ./tabbed.config.h;
   };
 
-  taffybar = callPackage ../applications/window-managers/taffybar {
-    inherit (haskellPackages) ghcWithPackages taffybar;
-  };
+  taffybar = callPackage ../applications/window-managers/taffybar { };
 
   telegram-desktop =
     kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop
