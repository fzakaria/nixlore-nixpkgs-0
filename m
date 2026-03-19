From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2026.1.2 -> 2026.3
Date: Thu, 19 Mar 2026 17:14:30 +0000
Message-ID: <501368.patch.038a9dbad2aa@nixpkgs.nixlore.dev>
In-Reply-To: <501368@nixpkgs.nixlore.dev>
References: <501368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501368/commits/038a9dbad2aa2c925ff8b32a514c3785655034c5
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix update.sh script to handle upstream JSON changes
---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++---
 pkgs/by-name/bu/burpsuite/update.sh   | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 449301d0bc86..0bc77aef2600 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2026.1.2";
+  version = "2026.3";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-KF6VOXO3IKsysA3SBJJzL+G2yQEVpCQKL6IMYQhYFMc=";
+        hash = "sha256-iGSXyF6Jh3eSuokzu8DNK6wIUw7a0px/Hg5QwzgMQY4=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-5LNzF68VhGdWttzZCkw/Ign4x6V4EhU/EHMddeSVirk=";
+        hash = "sha256-kr4Fa6NjaCiN6ulwr+HR6KN/DpYWFlzwnyO4E34x4yY=";
       };
 
   src = fetchurl {
diff --git a/pkgs/by-name/bu/burpsuite/update.sh b/pkgs/by-name/bu/burpsuite/update.sh
index 4824a5499471..663c0f743593 100755
--- a/pkgs/by-name/bu/burpsuite/update.sh
+++ b/pkgs/by-name/bu/burpsuite/update.sh
@@ -9,7 +9,7 @@ curl -s 'https://portswigger.net/burp/releases/data' | jq -r '
       [ .ResultSet.Results[]
         | select((.categories|sort) == (["Professional","Community"]|sort))
         | .builds[]
-        | select(.ProductPlatform == "Jar")
+        | select(.BuildCategoryPlatform == "Jar")
       ] as $all
       | ($all | max_by( (.Version // "") | split(".") | map(tonumber? // 0) ) | .Version) as $v
       | $all | map(select(.Version == $v))
@@ -17,8 +17,8 @@ curl -s 'https://portswigger.net/burp/releases/data' | jq -r '
 
 version=$(jq -r '.[0].Version' latest.json)
 
-comm_hex=$(jq -r '.[] | select(.ProductId=="community") .Sha256Checksum' latest.json)
-pro_hex=$(jq -r '.[] | select(.ProductId=="pro") .Sha256Checksum' latest.json)
+comm_hex=$(jq -r '.[] | select(.BuildCategoryId=="community") .Sha256Checksum' latest.json)
+pro_hex=$(jq -r '.[] | select(.BuildCategoryId=="pro") .Sha256Checksum' latest.json)
 
 comm_sri="sha256-$(printf %s "$comm_hex" | xxd -r -p | base64 -w0)"
 pro_sri="sha256-$(printf %s "$pro_hex" | xxd -r -p | base64 -w0)"
