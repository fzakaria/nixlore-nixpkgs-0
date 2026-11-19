From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/37] php.extensions.mongodb: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:37 +0000
Message-ID: <590531.patch.e8aae83fd8a5@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/e8aae83fd8a54c5a16e69af50b3681d035f9f2ba
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/mongodb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
index 75105fcba758..000d897ab5b7 100644
--- a/pkgs/development/php-packages/mongodb/default.nix
+++ b/pkgs/development/php-packages/mongodb/default.nix
@@ -13,14 +13,14 @@
   zlib,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "mongodb";
   version = "2.5.7";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-php-driver";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-aRn8CxV1P2xlH1qQjGEvuhLqVv1qYB9T88Vh3FpTd5A=";
     fetchSubmodules = true;
   };
@@ -44,4 +44,4 @@ buildPecl rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.php ];
   };
-}
+})
