From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] phpExtensions.ssh2: 1.4.1 -> 1.6.1
Date: Tue, 17 Nov 2026 15:26:42 +0000
Message-ID: <589556.patch.39d0187b3430@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/39d0187b343009b58d21b55eb012378e768e2c25
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pecl.php.net/package-info.php?package=ssh2&version=1.6.1
---
 pkgs/development/php-packages/ssh2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
index 09af195341ca..17c09ae296e4 100644
--- a/pkgs/development/php-packages/ssh2/default.nix
+++ b/pkgs/development/php-packages/ssh2/default.nix
@@ -1,21 +1,19 @@
 {
   buildPecl,
   lib,
-  php,
   libssh2,
 }:
 
 buildPecl rec {
-  version = "1.4.1";
+  version = "1.6.1";
   pname = "ssh2";
 
-  sha256 = "sha256-e8pbI/cx252O0K6l25uxXaj/EzsPu6lhArguldpNh2Q=";
+  sha256 = "sha256-IhLYJm31RlSygspoHum4LzEqd26AG2Z7KI2A81QXQe0=";
 
   buildInputs = [ libssh2 ];
   configureFlags = [ "--with-ssh2=${libssh2.dev}" ];
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://pecl.php.net/package-info.php?package=ssh2&version=${version}";
     description = "PHP bindings for the libssh2 library";
     license = lib.licenses.php301;
