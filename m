From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/37] php.extensions.amqp: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:21 +0000
Message-ID: <590531.patch.332207cb468f@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/332207cb468fdda9222d12f16366eb0308fba788
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index 02abc568b576..480a994254fb 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -6,17 +6,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "2.2.0";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "amqp";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "php-amqp";
     repo = "php-amqp";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HgwuQWxJFno24yo26qM30Qb8s3L9mYVntvMxC2MYxTk=";
   };
 
@@ -26,10 +23,10 @@ buildPecl {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${version}";
+    changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${finalAttrs.version}";
     description = "PHP extension to communicate with any AMQP compliant server";
     license = lib.licenses.php301;
     homepage = "https://github.com/php-amqp/php-amqp";
     teams = [ lib.teams.php ];
   };
-}
+})
