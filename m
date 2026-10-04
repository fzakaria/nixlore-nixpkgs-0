From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/38] php86Extensions.imap: mark broken
Date: Sun, 04 Oct 2026 22:07:47 +0000
Message-ID: <570303.patch.8e4f0711a0fa@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/8e4f0711a0faac5391ec2135ae4c69e8433ae78c
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2dfc5ff1753f742aca3e998fb76667a350e41885)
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
