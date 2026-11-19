From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/37] php.extensions.ssh2: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:49 +0000
Message-ID: <590531.patch.423441985ee0@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/423441985ee0a5766341a4c6f8e75fb6b3bdf496
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/ssh2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
index 17c09ae296e4..47199bf02173 100644
--- a/pkgs/development/php-packages/ssh2/default.nix
+++ b/pkgs/development/php-packages/ssh2/default.nix
@@ -4,9 +4,9 @@
   libssh2,
 }:
 
-buildPecl rec {
-  version = "1.6.1";
+buildPecl (finalAttrs: {
   pname = "ssh2";
+  version = "1.6.1";
 
   sha256 = "sha256-IhLYJm31RlSygspoHum4LzEqd26AG2Z7KI2A81QXQe0=";
 
@@ -14,11 +14,11 @@ buildPecl rec {
   configureFlags = [ "--with-ssh2=${libssh2.dev}" ];
 
   meta = {
-    changelog = "https://pecl.php.net/package-info.php?package=ssh2&version=${version}";
+    changelog = "https://pecl.php.net/package-info.php?package=ssh2&version=${finalAttrs.version}";
     description = "PHP bindings for the libssh2 library";
     license = lib.licenses.php301;
     homepage = "https://github.com/php/pecl-networking-ssh2";
     maintainers = [ lib.maintainers.ostrolucky ];
     teams = [ lib.teams.php ];
   };
-}
+})
