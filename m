From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] pocket-casts: use electron_36
Date: Tue, 07 Oct 2025 16:55:04 +0000
Message-ID: <449567.patch.d695254ccb17@nixpkgs.nixlore.dev>
In-Reply-To: <449567@nixpkgs.nixlore.dev>
References: <449567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449567/commits/d695254ccb17b0ce7731a6568c26dd0820806dab
X-GitHub-Login: stuct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FelicianoTech/pocket-casts-desktop-app/commit/3eefe6e665f0d757451325456d9fb63d51242d96
(cherry picked from commit 7db933971b7bde1d3cc14cbea81530b6e8339776)
---
 pkgs/by-name/po/pocket-casts/package.nix | 6 ++++--
 pkgs/top-level/all-packages.nix          | 4 ----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index 2cb63dabe04a..0d54ee676202 100644
--- a/pkgs/by-name/po/pocket-casts/package.nix
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -5,9 +5,11 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
-  electron,
+  electron_36,
 }:
-
+let
+  electron = electron_36;
+in
 buildNpmPackage rec {
   pname = "pocket-casts";
   version = "0.10.4";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0934c9ff9972..738742dd758d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2372,10 +2372,6 @@ with pkgs;
 
   patool = with python3Packages; toPythonApplication patool;
 
-  pocket-casts = callPackage ../by-name/po/pocket-casts/package.nix {
-    electron = electron_35;
-  };
-
   pixcat = with python3Packages; toPythonApplication pixcat;
 
   pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
