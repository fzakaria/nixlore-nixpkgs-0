From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/37] php.extensions.pinba: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:44 +0000
Message-ID: <590531.patch.0890952244e0@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/0890952244e065cefefced3ca99c64a61f508f17
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pinba/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/pinba/default.nix b/pkgs/development/php-packages/pinba/default.nix
index b01378f946a5..9fe9cddbd2ed 100644
--- a/pkgs/development/php-packages/pinba/default.nix
+++ b/pkgs/development/php-packages/pinba/default.nix
@@ -5,14 +5,14 @@
   fetchFromGitHub,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "pinba";
   version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "tony2001";
     repo = "pinba_extension";
-    tag = "RELEASE_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    tag = "RELEASE_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-XiK7U770RIn7QX+336z3da+WYGgLnqG4ijyUpQ3GDHM=";
   };
 
@@ -31,4 +31,4 @@ buildPecl rec {
     homepage = "http://pinba.org/";
     teams = [ lib.teams.php ];
   };
-}
+})
