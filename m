From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.imap: mark broken
Date: Tue, 06 Oct 2026 18:44:29 +0000
Message-ID: <570968.patch.2dfc5ff1753f@nixpkgs.nixlore.dev>
In-Reply-To: <570968@nixpkgs.nixlore.dev>
References: <570968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570968/commits/2dfc5ff1753f742aca3e998fb76667a350e41885
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/imap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/imap/default.nix b/pkgs/development/php-packages/imap/default.nix
index 522e751dfd56..7c8e1715d250 100644
--- a/pkgs/development/php-packages/imap/default.nix
+++ b/pkgs/development/php-packages/imap/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   fetchpatch,
   lib,
+  php,
   libkrb5,
   openssl,
   pam,
@@ -44,6 +45,7 @@ buildPecl {
   doCheck = true;
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP extension for checking the spelling of a word";
     homepage = "https://pecl.php.net/package/imap";
     license = lib.licenses.php301;
