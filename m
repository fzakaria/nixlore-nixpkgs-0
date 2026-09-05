From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] simulide_1_2_0: drop
Date: Sat, 05 Sep 2026 18:35:04 +0000
Message-ID: <560292.patch.663c59ef0292@nixpkgs.nixlore.dev>
In-Reply-To: <560292@nixpkgs.nixlore.dev>
References: <560292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560292/commits/663c59ef0292ac4ad404da0105fbfeb03d7079d2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 12 +-----------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  1 -
 3 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 1a07fe5490d6..fefec77b1fd6 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -38,16 +38,6 @@ let
         hash = "sha256-Ec72OE4xBlanFFzrrGu0lTY2BEVu7slc1+ZDFr8lUT8=";
       };
     };
-    "1.2.0" = rec {
-      release = "RC1";
-      rev = "da3a925491fab9fa2a8633d18e45f8e1b576c9d2";
-      src = fetchFromGitHub {
-        owner = "Arcachofo";
-        repo = "SimulIDE-dev";
-        hash = "sha256-6Gh0efBizDK1rUNkyU+/ysj7QwkAs3kTA1mQZYFb/pI=";
-        inherit rev;
-      };
-    };
     "2.0.0" = rec {
       release = "R${rev}";
       rev = "260501";
@@ -70,7 +60,7 @@ let
     else
       "resources/icons/simulide.png";
 
-  release' = lib.optionalString (lib.versionOlder versionNum "1.2.0") "-" + release;
+  release' = lib.optionalString (lib.versionOlder versionNum "2.0.0") "-" + release;
 in
 
 stdenv.mkDerivation {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 90369d595043..d5a42f708b0a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2294,6 +2294,7 @@ mapAliases {
   simpleDBus = warnAlias "'simpleDBus' has been renamed to 'simpledbus'" simpledbus; # Added 2026-02-12
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
   simpleTpmPk11 = warnAlias "'simpleTpmPk11' has been renamed to 'simple-tpm-pk11'" simple-tpm-pk11; # Added 2026-02-12
+  simulide_1_2_0 = throw "'simulide_1_2_0' has been scrapped by upstream and is superseded by simulide_2_0_0, which contains breaking changes"; # Added 2026-09-05
   sioclient = throw "'sioclient' has been removed as it is no longer used by freedv, and doesn't build with newer asio"; # Added 2025-12-03
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
   sipwitch = throw "'sipwitch' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddb062b746ef..b710c2047018 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10256,7 +10256,6 @@ with pkgs;
   simulide_0_4_15 = callPackage ../by-name/si/simulide/package.nix { versionNum = "0.4.15"; };
   simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
   simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
-  simulide_1_2_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.2.0"; };
   simulide_2_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "2.0.0"; };
 
   # this is the same but without the (sizable) 3D models library
