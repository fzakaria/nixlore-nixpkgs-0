From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/37] php.extensions.pspell: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:45 +0000
Message-ID: <590531.patch.cde69dccb531@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/cde69dccb531ebe36d9a26f74628e615a6e23306
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pspell/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/pspell/default.nix b/pkgs/development/php-packages/pspell/default.nix
index 0f2a225f9c99..a670e5c1c86f 100644
--- a/pkgs/development/php-packages/pspell/default.nix
+++ b/pkgs/development/php-packages/pspell/default.nix
@@ -6,17 +6,14 @@
   php,
 }:
 
-let
-  version = "1.0.1";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "pspell";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "pecl-text-pspell";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-IVBuEVsUKah8W+oVpIPT9Iln6MFox0e5/5Y14/Kgcg4=";
   };
 
@@ -31,4 +28,4 @@ buildPecl {
     license = lib.licenses.php301;
     teams = [ lib.teams.php ];
   };
-}
+})
