From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] zotero: Replace rec with finalAttrs
Date: Fri, 23 Jan 2026 15:16:50 +0000
Message-ID: <483099.patch.deba72580588@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/deba72580588ac0d2c5b0974b8a761f491dddaa2
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 2dce3064cc7e..3dbb4f71c767 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -152,7 +152,7 @@ let
   };
 
 in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   inherit
     pname
     version
@@ -249,7 +249,7 @@ buildNpmPackage rec {
     name = "zotero";
     exec = "zotero -url %U";
     icon = "zotero";
-    comment = meta.description;
+    comment = finalAttrs.meta.description;
     desktopName = "Zotero";
     genericName = "Reference Management";
     categories = [
@@ -305,4 +305,4 @@ buildNpmPackage rec {
       justanotherariel
     ];
   };
-}
+})
