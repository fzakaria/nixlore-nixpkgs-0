From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/37] php.extensions.maxminddb: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:32 +0000
Message-ID: <590531.patch.0e53e884055a@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/0e53e884055ac71dde4005fc959b3ac97db3cade
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/maxminddb/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/maxminddb/default.nix b/pkgs/development/php-packages/maxminddb/default.nix
index f888b4945161..e673e3b8ee95 100644
--- a/pkgs/development/php-packages/maxminddb/default.nix
+++ b/pkgs/development/php-packages/maxminddb/default.nix
@@ -4,17 +4,15 @@
   fetchFromGitHub,
   libmaxminddb,
 }:
-let
+
+buildPecl (finalAttrs: {
   pname = "maxminddb";
   version = "1.14.0";
-in
-buildPecl {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "maxmind";
     repo = "MaxMind-DB-Reader-php";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2ooq36ylpS+RchgyLc1N+q20ona+j8Rsg27vGSRni5I=";
   };
 
@@ -31,4 +29,4 @@ buildPecl {
     maintainers = with lib.maintainers; [ helsinki-Jo ];
     teams = [ lib.teams.php ];
   };
-}
+})
