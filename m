From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sc2-headless: add the 2019 season 2 and 3 map packs
Date: Mon, 28 Sep 2026 17:30:17 +0000
Message-ID: <567952.patch.153829d42917@nixpkgs.nixlore.dev>
In-Reply-To: <567952@nixpkgs.nixlore.dev>
References: <567952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567952/commits/153829d4291744cbcdc005a65358eecb03d411e4
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc2-headless/maps.nix    | 10 ++++++++++
 pkgs/by-name/sc/sc2-headless/package.nix |  3 ++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sc2-headless/maps.nix b/pkgs/by-name/sc/sc2-headless/maps.nix
index 120d2e802825..03770fc0cbce 100644
--- a/pkgs/by-name/sc/sc2-headless/maps.nix
+++ b/pkgs/by-name/sc/sc2-headless/maps.nix
@@ -75,4 +75,14 @@ in
     sha256 = "1dlk9zza8h70lbjvg2ykc5wr9vsvvdk02szwrkgdw26mkssl2rg9";
     stripRoot = false;
   };
+  ladder2019season2 = fetchzip' {
+    url = "http://blzdistsc2-a.akamaihd.net/MapPacks/Ladder2019Season2.zip";
+    hash = "sha256-JlgjkNfN6pTG6mb4jjOHad+yNdZso23FBUik5UWaTvE=";
+    stripRoot = false;
+  };
+  ladder2019season3 = fetchzip' {
+    url = "http://blzdistsc2-a.akamaihd.net/MapPacks/Ladder2019Season3.zip";
+    hash = "sha256-e69aRDkHi/DJ3j0U1HyYhZjPgYaB+KQefS1lgH5DgiY=";
+    stripRoot = false;
+  };
 }
diff --git a/pkgs/by-name/sc/sc2-headless/package.nix b/pkgs/by-name/sc/sc2-headless/package.nix
index 2dd8b06802dc..0bf07a86c512 100644
--- a/pkgs/by-name/sc/sc2-headless/package.nix
+++ b/pkgs/by-name/sc/sc2-headless/package.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -ur "${maps.minigames}"/* "${maps.melee}"/* "${maps.ladder2017season1}"/* "${maps.ladder2017season2}"/* "${maps.ladder2017season3}"/* \
       "${maps.ladder2017season4}"/* "${maps.ladder2018season1}"/* "${maps.ladder2018season2}"/* \
-      "${maps.ladder2018season3}"/*  "${maps.ladder2018season4}"/* "${maps.ladder2019season1}"/* "$out"/Maps/
+      "${maps.ladder2018season3}"/*  "${maps.ladder2018season4}"/* "${maps.ladder2019season1}"/* \
+      "${maps.ladder2019season2}"/* "${maps.ladder2019season3}"/* "$out"/Maps/
   '';
 
   preFixup = ''
