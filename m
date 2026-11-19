From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/37] php.extensions.pcov: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:41 +0000
Message-ID: <590531.patch.9b00569365b6@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/9b00569365b6792f6416d2712a2965d9786e1d60
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pcov/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
index 56e882633805..7b1e7e0d50e6 100644
--- a/pkgs/development/php-packages/pcov/default.nix
+++ b/pkgs/development/php-packages/pcov/default.nix
@@ -4,20 +4,16 @@
   php,
   pcre2,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
-let
-  version = "1.0.12";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "pcov";
+  version = "1.0.12";
 
   src = fetchFromGitHub {
     owner = "krakjoe";
     repo = "pcov";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yz+c1FrjGJAUgnu+azvebqoAN3I/GXLeAlKobNdDiHI=";
   };
 
@@ -25,10 +21,10 @@ buildPecl {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/krakjoe/pcov/releases/tag/v${version}";
+    changelog = "https://github.com/krakjoe/pcov/releases/tag/v${finalAttrs.version}";
     description = "Self contained php-code-coverage compatible driver for PHP";
     license = lib.licenses.php301;
     homepage = "https://github.com/krakjoe/pcov";
     teams = [ lib.teams.php ];
   };
-}
+})
