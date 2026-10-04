From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/38] php86Extensions.wikidiff2: mark broken
Date: Sun, 04 Oct 2026 22:07:46 +0000
Message-ID: <570303.patch.1b181c33b43a@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/1b181c33b43a1611087e5b4b352545409f7f27fe
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52ec6ee6330abd2715c3ece72ec9c674514dc1d2)
---
 pkgs/development/php-packages/wikidiff2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
index 295e68783a7f..f06f76657895 100644
--- a/pkgs/development/php-packages/wikidiff2/default.nix
+++ b/pkgs/development/php-packages/wikidiff2/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  php,
   buildPecl,
   fetchFromGitHub,
   pkg-config,
@@ -21,6 +22,7 @@ buildPecl rec {
   buildInputs = [ libthai ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP extension which formats changes between two input texts, producing HTML or JSON";
     license = lib.licenses.gpl2;
     homepage = "https://www.mediawiki.org/wiki/Wikidiff2";
