From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.pcov: mark broken
Date: Tue, 06 Oct 2026 20:11:18 +0000
Message-ID: <571018.patch.c3fd60a0a3ae@nixpkgs.nixlore.dev>
In-Reply-To: <571018@nixpkgs.nixlore.dev>
References: <571018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571018/commits/c3fd60a0a3aea73bdec4200a6099055e3f5dc11f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pcov/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
index c925662e6f5b..56e882633805 100644
--- a/pkgs/development/php-packages/pcov/default.nix
+++ b/pkgs/development/php-packages/pcov/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   pcre2,
   fetchFromGitHub,
   fetchpatch,
@@ -23,6 +24,7 @@ buildPecl {
   buildInputs = [ pcre2 ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://github.com/krakjoe/pcov/releases/tag/v${version}";
     description = "Self contained php-code-coverage compatible driver for PHP";
     license = lib.licenses.php301;
