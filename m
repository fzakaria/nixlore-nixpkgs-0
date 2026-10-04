From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/38] php86Extensions.ssh2: mark broken
Date: Sun, 04 Oct 2026 22:08:01 +0000
Message-ID: <570303.patch.315864d135c2@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/315864d135c24988332dc316d49e35e1592f51ab
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9a1a32a66665932c7db3d2cc64ad8092d83c375)
---
 pkgs/development/php-packages/ssh2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
index 153dfe60e2b1..09af195341ca 100644
--- a/pkgs/development/php-packages/ssh2/default.nix
+++ b/pkgs/development/php-packages/ssh2/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   libssh2,
 }:
 
@@ -14,6 +15,7 @@ buildPecl rec {
   configureFlags = [ "--with-ssh2=${libssh2.dev}" ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://pecl.php.net/package-info.php?package=ssh2&version=${version}";
     description = "PHP bindings for the libssh2 library";
     license = lib.licenses.php301;
