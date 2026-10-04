From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] php86Extensions.pspell: mark broken
Date: Sun, 04 Oct 2026 22:07:48 +0000
Message-ID: <570303.patch.746d75d8a96f@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/746d75d8a96f089a506c576cc98437260eb7aa68
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 190ca16ce60456495f6cd762310906e2574b9abe)
---
 pkgs/development/php-packages/pspell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/pspell/default.nix b/pkgs/development/php-packages/pspell/default.nix
index f1380c4c3918..ae0fbd63d027 100644
--- a/pkgs/development/php-packages/pspell/default.nix
+++ b/pkgs/development/php-packages/pspell/default.nix
@@ -3,6 +3,7 @@
   buildPecl,
   fetchFromGitHub,
   lib,
+  php,
 }:
 
 let
@@ -24,6 +25,7 @@ buildPecl {
   doCheck = true;
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP extension for checking the spelling of a word";
     homepage = "https://pecl.php.net/package/pspell";
     license = lib.licenses.php301;
