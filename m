From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/37] php.extensions.memcache: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:33 +0000
Message-ID: <590531.patch.d02c6f5c4bd1@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/d02c6f5c4bd1d0a68eb4315629d47680fe389030
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memcache/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/memcache/default.nix b/pkgs/development/php-packages/memcache/default.nix
index db39a40241ad..9c0fe9bec0d8 100644
--- a/pkgs/development/php-packages/memcache/default.nix
+++ b/pkgs/development/php-packages/memcache/default.nix
@@ -7,14 +7,14 @@
   pkg-config,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "memcache";
   version = "8.2";
 
   src = fetchFromGitHub {
     owner = "websupport-sk";
     repo = "pecl-memcache";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-77GvQ59XUpIZmdYZP6IhtjdkYwXKuNBSG+LBScz2BtI=";
   };
 
@@ -33,4 +33,4 @@ buildPecl rec {
     teams = [ lib.teams.php ];
     broken = lib.versionAtLeast php.version "8.5";
   };
-}
+})
