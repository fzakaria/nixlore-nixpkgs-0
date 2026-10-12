From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport_17: remove
Date: Mon, 12 Oct 2026 15:57:24 +0000
Message-ID: <573260.patch.ec625f600c86@nixpkgs.nixlore.dev>
In-Reply-To: <573260@nixpkgs.nixlore.dev>
References: <573260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573260/commits/ec625f600c860584f6ec5c1932596af38cdb3957
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/teleport.nix                |  1 -
 pkgs/by-name/te/teleport_17/package.nix | 18 ------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/te/teleport_17/package.nix

diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
index e1dc146ce2da..043660da7993 100644
--- a/nixos/tests/teleport.nix
+++ b/nixos/tests/teleport.nix
@@ -9,7 +9,6 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
 
 let
   packages = with pkgs; {
-    "17" = teleport_17;
     "18" = teleport_18;
   };
 
diff --git a/pkgs/by-name/te/teleport_17/package.nix b/pkgs/by-name/te/teleport_17/package.nix
deleted file mode 100644
index a2314bead65f..000000000000
--- a/pkgs/by-name/te/teleport_17/package.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  buildTeleport,
-  buildGoModule,
-  wasm-bindgen-cli_0_2_95,
-  withRdpClient ? true,
-  extPatches ? [ ],
-}:
-
-buildTeleport {
-  version = "17.7.26";
-  hash = "sha256-JwPW+w2ZS4jGWxf0GZgf3UMUrxKcIthnvZT8nImtE2c=";
-  vendorHash = "sha256-YX0HC+cU3YpAdToALJa/FeCc8ANEq7E+zExzX42lk9c=";
-  cargoHash = "sha256-BE/TBZoOaB3Th14E+t3qJ+0Uww56TtRA1sRQ+usFo+Y=";
-  pnpmHash = "sha256-oVQF+Ba7zLCr86pPzFydVOBzA3GSzvtIfoggtiO2oFQ=";
-
-  wasm-bindgen-cli = wasm-bindgen-cli_0_2_95;
-  inherit buildGoModule withRdpClient extPatches;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b50cb5171c17..2c5eaa7b4107 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2574,6 +2574,7 @@ mapAliases {
   tegaki-zinnia-japanese = throw "'tegaki-zinnia-japanese' has been removed due to lack of maintenance"; # Added 2025-09-10
   telepathy-haze = throw "'telepathy-haze' has been removed due to being unmaintained and broken since 2023"; # Added 2025-11-04
   teleport_16 = throw "teleport 16 has been removed as it is EOL. Please upgrade to Teleport 17 or later"; # Added 2025-11-10
+  teleport_17 = throw "teleport 17 has been removed as it is EOL. Please upgrade to Teleport 18"; # Added 2026-10-12
   temporalite = throw "'temporalite' has been removed as it is obsolete and unmaintained, please use 'temporal-cli' instead (with `temporal server start-dev`)"; # Added 2025-06-26
   temurin-bin-23 = throw "Temurin 23 has been removed as it has reached its end of life"; # Added 2025-11-04
   temurin-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
