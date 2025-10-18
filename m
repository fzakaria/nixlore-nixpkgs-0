From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nexusmods-app: 0.17.2 -> 0.18.2
Date: Sat, 18 Oct 2025 11:14:25 +0000
Message-ID: <453195.patch.124daa0e2840@nixpkgs.nixlore.dev>
In-Reply-To: <453195@nixpkgs.nixlore.dev>
References: <453195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453195/commits/124daa0e28403a040f92e0015eab8204ecf5faa5
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79119c884ff48ed3f127691805a4df647b3157e9)
---
 pkgs/by-name/ne/nexusmods-app/deps.json       | 20 +++++-----
 .../ne/nexusmods-app/game-hashes/default.nix  |  4 +-
 pkgs/by-name/ne/nexusmods-app/package.nix     |  4 +-
 .../ne/nexusmods-app/vendored/games.json      | 40 +++++++++----------
 4 files changed, 34 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/deps.json b/pkgs/by-name/ne/nexusmods-app/deps.json
index a86b6071929b..8a7000283848 100644
--- a/pkgs/by-name/ne/nexusmods-app/deps.json
+++ b/pkgs/by-name/ne/nexusmods-app/deps.json
@@ -261,8 +261,8 @@
   },
   {
     "pname": "DuckDB.NativeBinaries",
-    "version": "1.3.2",
-    "hash": "sha256-wHFmXCpJI44wr1mgybl+4QKhX+CwME9+Smzhi5G9G4w="
+    "version": "1.4.0",
+    "hash": "sha256-27G7ptdNsjebMOrcegl0tgR2pvfvLS4RxQmw21k5Zuc="
   },
   {
     "pname": "DynamicData",
@@ -1926,23 +1926,23 @@
   },
   {
     "pname": "NexusMods.HyperDuck",
-    "version": "0.24.0",
-    "hash": "sha256-DQP/Jq+19282NbTrwiCEOFwtbagbVhc8tmtruBLV470="
+    "version": "0.28.0",
+    "hash": "sha256-vJW/9DbnSIzxH6CR1CzMru0w/BA7HwxuJ0TiKt6NgcQ="
   },
   {
     "pname": "NexusMods.MnemonicDB",
-    "version": "0.24.0",
-    "hash": "sha256-QIuX3I/tAc37hmmvhrOQZcv5U40Sa6HeR00wTlmgFF0="
+    "version": "0.28.0",
+    "hash": "sha256-AzSzn2mdp4sx1ntOfm03kWlfo/mxxURcEMmChxSyEAI="
   },
   {
     "pname": "NexusMods.MnemonicDB.Abstractions",
-    "version": "0.24.0",
-    "hash": "sha256-SaVCEfgG1d+4wAtBdq9i5atbZsyBe6OEXt367eMOj1A="
+    "version": "0.28.0",
+    "hash": "sha256-c6hEojlKk8B//lpEyxrYBy/QlpixzDE4LJq+sk4XZDY="
   },
   {
     "pname": "NexusMods.MnemonicDB.SourceGenerator",
-    "version": "0.24.0",
-    "hash": "sha256-vEALZe2bs1fm2r7TyOG2UJNbeudadc3BtdE5ezppINg="
+    "version": "0.28.0",
+    "hash": "sha256-o888EyOAzDypNzhZTtW8BZp0Ew/fOUsho6IeBbGlmNM="
   },
   {
     "pname": "NexusMods.Paths",
diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
index 99d3e349cbda..af6ac0775238 100644
--- a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
+++ b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 let
-  release = "vD0E6FC9F3A82C2E9";
+  release = "vc2e27b8bf8632dca";
   owner = "Nexus-Mods";
   repo = "game-hashes";
   repoURL = "https://github.com/${owner}/${repo}";
@@ -8,7 +8,7 @@ let
   # Define a binding so that `update-source-version` can find it
   src = fetchurl {
     url = "${repoURL}/releases/download/${release}/game_hashes_db.zip";
-    hash = "sha256-ACwhWSoxe1CxBWhkgixZeLKpfdXAnavd/30ELInVtZM=";
+    hash = "sha256-lu/C/WkjXtGJuZrsTg9fc/aEyJSsj9unjz1Sym39/b8=";
     passthru = {
       inherit
         src # Also for `update-source-version` support
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 80376f70fe0e..5bcea550ddf8 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -22,13 +22,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   inherit pname;
-  version = "0.17.2";
+  version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "Nexus-Mods";
     repo = "NexusMods.App";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2B5n1yN42birMJ1YaUU/KjzhHIJTv8nwrupc0ULc8Hc=";
+    hash = "sha256-+ayYRNclxbBedH6gIWTh5wI/AIvMzSq4x5fQXzxOT5c=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/ne/nexusmods-app/vendored/games.json b/pkgs/by-name/ne/nexusmods-app/vendored/games.json
index 3995eba3b599..1ee7cae625b9 100644
--- a/pkgs/by-name/ne/nexusmods-app/vendored/games.json
+++ b/pkgs/by-name/ne/nexusmods-app/vendored/games.json
@@ -6,12 +6,12 @@
     "forum_url": "https://forums.nexusmods.com/games/19-stardew-valley/",
     "nexusmods_url": "https://www.nexusmods.com/stardewvalley",
     "genre": "Simulation",
-    "file_count": 141253,
-    "downloads": 614556730,
+    "file_count": 141993,
+    "downloads": 619854329,
     "domain_name": "stardewvalley",
     "approved_date": 1457432329,
-    "mods": 25471,
-    "collections": 2025
+    "mods": 25658,
+    "collections": 2049
   },
   {
     "id": 1704,
@@ -20,12 +20,12 @@
     "forum_url": "https://forums.nexusmods.com/games/6-skyrim/",
     "nexusmods_url": "https://www.nexusmods.com/skyrimspecialedition",
     "genre": "RPG",
-    "file_count": 653576,
-    "downloads": 8992667521,
+    "file_count": 656636,
+    "downloads": 9072303822,
     "domain_name": "skyrimspecialedition",
     "approved_date": 1477480498,
-    "mods": 117157,
-    "collections": 4847
+    "mods": 117768,
+    "collections": 4872
   },
   {
     "id": 3174,
@@ -34,12 +34,12 @@
     "forum_url": "https://forums.nexusmods.com/games/9-mount-blade-ii-bannerlord/",
     "nexusmods_url": "https://www.nexusmods.com/mountandblade2bannerlord",
     "genre": "Strategy",
-    "file_count": 50070,
-    "downloads": 114524055,
+    "file_count": 50300,
+    "downloads": 115343239,
     "domain_name": "mountandblade2bannerlord",
     "approved_date": 1582898627,
-    "mods": 6265,
-    "collections": 292
+    "mods": 6294,
+    "collections": 293
   },
   {
     "id": 3333,
@@ -48,12 +48,12 @@
     "forum_url": "https://forums.nexusmods.com/games/1-cyberpunk-2077/",
     "nexusmods_url": "https://www.nexusmods.com/cyberpunk2077",
     "genre": "Action",
-    "file_count": 123015,
-    "downloads": 894075844,
+    "file_count": 123906,
+    "downloads": 908587568,
     "domain_name": "cyberpunk2077",
     "approved_date": 1607433331,
-    "mods": 17664,
-    "collections": 1584
+    "mods": 17809,
+    "collections": 1602
   },
   {
     "id": 3474,
@@ -62,11 +62,11 @@
     "forum_url": "https://forums.nexusmods.com/games/2-baldurs-gate-3/",
     "nexusmods_url": "https://www.nexusmods.com/baldursgate3",
     "genre": "RPG",
-    "file_count": 103892,
-    "downloads": 342668709,
+    "file_count": 104549,
+    "downloads": 345662936,
     "domain_name": "baldursgate3",
     "approved_date": 1602863114,
-    "mods": 14725,
-    "collections": 1800
+    "mods": 14843,
+    "collections": 1805
   }
 ]
