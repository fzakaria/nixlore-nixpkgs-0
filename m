From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] pomerium{,-cli}: concatMap id -> concatLists
Date: Sun, 26 Oct 2025 11:13:23 +0000
Message-ID: <455794.patch.c764f859060f@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/c764f859060f5672abe0a8929025e39e9aace735
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomerium-cli/package.nix | 5 ++---
 pkgs/by-name/po/pomerium/package.nix     | 5 ++---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/pomerium-cli/package.nix b/pkgs/by-name/po/pomerium-cli/package.nix
index f5ffc12be062..b6f83075e1c1 100644
--- a/pkgs/by-name/po/pomerium-cli/package.nix
+++ b/pkgs/by-name/po/pomerium-cli/package.nix
@@ -7,8 +7,7 @@
 let
   inherit (lib)
     concatStringsSep
-    concatMap
-    id
+    concatLists
     mapAttrsToList
     ;
 in
@@ -41,7 +40,7 @@ buildGoModule rec {
         };
       };
       concatStringsSpace = list: concatStringsSep " " list;
-      mapAttrsToFlatList = fn: list: concatMap id (mapAttrsToList fn list);
+      mapAttrsToFlatList = fn: list: concatLists (mapAttrsToList fn list);
       varFlags = concatStringsSpace (
         mapAttrsToFlatList (
           package: packageVars:
diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 29cdd4ffb67c..ac9a1a409aa9 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -12,8 +12,7 @@
 let
   inherit (lib)
     concatStringsSep
-    concatMap
-    id
+    concatLists
     mapAttrsToList
     ;
 in
@@ -78,7 +77,7 @@ buildGoModule rec {
         };
       };
       concatStringsSpace = list: concatStringsSep " " list;
-      mapAttrsToFlatList = fn: list: concatMap id (mapAttrsToList fn list);
+      mapAttrsToFlatList = fn: list: concatLists (mapAttrsToList fn list);
       varFlags = concatStringsSpace (
         mapAttrsToFlatList (
           package: packageVars:
