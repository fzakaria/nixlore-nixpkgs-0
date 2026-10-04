From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/38] php86Extensions.pcov: mark broken
Date: Sun, 04 Oct 2026 22:08:05 +0000
Message-ID: <570303.patch.44a9f8b5a75b@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/44a9f8b5a75ba3ab156a9303edb83e478efbd4d3
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3fd60a0a3aea73bdec4200a6099055e3f5dc11f)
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
