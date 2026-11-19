From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/37] php.extensions.imap: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:30 +0000
Message-ID: <590531.patch.d74b7d618596@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/d74b7d618596d10eb2c54ffa0c519aa24a654f9e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/imap/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/imap/default.nix b/pkgs/development/php-packages/imap/default.nix
index a86386184f29..c0c69e9ade3e 100644
--- a/pkgs/development/php-packages/imap/default.nix
+++ b/pkgs/development/php-packages/imap/default.nix
@@ -1,7 +1,6 @@
 {
   buildPecl,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   php,
   libkrb5,
@@ -12,17 +11,14 @@
   uwimap,
 }:
 
-let
+buildPecl (finalAttrs: {
   version = "1.0.3";
-in
-buildPecl {
-  inherit version;
   pname = "imap";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "pecl-mail-imap";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-eDrznw5OtQXJZa7dR9roUiJyINXFZI5qmS+cyoaGHnk=";
   };
 
@@ -51,4 +47,4 @@ buildPecl {
     license = lib.licenses.php301;
     teams = [ lib.teams.php ];
   };
-}
+})
