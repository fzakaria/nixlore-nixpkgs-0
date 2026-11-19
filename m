From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/37] php.extensions.uuid: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:51 +0000
Message-ID: <590531.patch.1999236837ed@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/1999236837ed67cebce97fb49cdf3207dd9dfce1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/uuid/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/uuid/default.nix b/pkgs/development/php-packages/uuid/default.nix
index 1b7b045ed0dd..7327e959d045 100644
--- a/pkgs/development/php-packages/uuid/default.nix
+++ b/pkgs/development/php-packages/uuid/default.nix
@@ -5,17 +5,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "1.3.0";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "uuid";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "pecl-networking-uuid";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-00zJ//O1xqKTedRYThzeXOuL25wKLMZXjJWm/eXLkC4=";
   };
 
@@ -26,11 +23,11 @@ buildPecl {
   env.PHP_UUID_DIR = libuuid;
 
   meta = {
-    changelog = "https://github.com/php/pecl-networking-uuid/releases/tag/v${version}";
+    changelog = "https://github.com/php/pecl-networking-uuid/releases/tag/v${finalAttrs.version}";
     description = "Wrapper around Universally Unique IDentifier library (libuuid)";
     license = lib.licenses.lgpl21Plus;
     homepage = "https://github.com/php/pecl-networking-uuid";
     teams = [ lib.teams.php ];
     platforms = lib.platforms.linux;
   };
-}
+})
