From: "Joshua Perry" <josh@6bit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.BerkeleyDB: Only downgrade darwin to db4
Date: Fri, 23 Oct 2026 17:28:04 +0000
Message-ID: <577959.patch.d2ab7b83fefb@nixpkgs.nixlore.dev>
In-Reply-To: <577959@nixpkgs.nixlore.dev>
References: <577959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577959/commits/d2ab7b83fefb2edb46af17d51f13daa379b251f7
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A commit in 26.05 downgraded libdb to db4 on every platform to fix a darwin build
error in pkgs.db, this caused an on-disk format downgrade from 25.11.
This fix targets the downgrade to only darwin.
---
 pkgs/top-level/perl-packages.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8986e0b13b67..bfd9385b169f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2435,10 +2435,14 @@ with self;
       hash = "sha256-QQqonnIylB1JEGyeBI1jN0dVQ+wdIz6nzbcly1uWNQQ=";
     };
 
-    preConfigure = ''
-      echo "LIB = ${pkgs.db4.out}/lib" > config.in
-      echo "INCLUDE = ${pkgs.db4.dev}/include" >> config.in
-    '';
+    preConfigure =
+      let
+        db = if stdenv.hostPlatform.isDarwin then pkgs.db4 else pkgs.db;
+      in
+      ''
+        echo "LIB = ${db.out}/lib" > config.in
+        echo "INCLUDE = ${db.dev}/include" >> config.in
+      '';
     meta = {
       description = "Perl extension for Berkeley DB version 2, 3, 4, 5 or 6";
       license = with lib.licenses; [
