From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] php.extensions.msgpack: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:38 +0000
Message-ID: <590531.patch.04e98d4ea7cd@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/04e98d4ea7cd360a2f9dea3b546cfc6862dd78b7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/msgpack/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/msgpack/default.nix b/pkgs/development/php-packages/msgpack/default.nix
index 8c1f5e3a48aa..7831b0028801 100644
--- a/pkgs/development/php-packages/msgpack/default.nix
+++ b/pkgs/development/php-packages/msgpack/default.nix
@@ -4,19 +4,19 @@
   php,
 }:
 
-buildPecl rec {
-  version = "3.0.1";
+buildPecl (finalAttrs: {
   pname = "msgpack";
+  version = "3.0.1";
 
   sha256 = "sha256-4wvjVat5qupFaGkvvWBz/Xx/UOqNPPEu3OQPwMkh2Gg=";
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://pecl.php.net/package-info.php?package=msgpack&version=${version}";
+    changelog = "https://pecl.php.net/package-info.php?package=msgpack&version=${finalAttrs.version}";
     description = "PHP extension for interfacing with MessagePack";
     homepage = "https://github.com/msgpack/msgpack-php";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.ostrolucky ];
     teams = [ lib.teams.php ];
   };
-}
+})
