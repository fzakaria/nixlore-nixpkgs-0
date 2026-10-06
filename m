From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.msgpack: mark broken
Date: Tue, 06 Oct 2026 20:15:08 +0000
Message-ID: <571022.patch.d61da723d702@nixpkgs.nixlore.dev>
In-Reply-To: <571022@nixpkgs.nixlore.dev>
References: <571022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571022/commits/d61da723d7023a0b05613dabeedbce730947fe0a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/msgpack/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/msgpack/default.nix b/pkgs/development/php-packages/msgpack/default.nix
index df746a99829b..d5284836973a 100644
--- a/pkgs/development/php-packages/msgpack/default.nix
+++ b/pkgs/development/php-packages/msgpack/default.nix
@@ -1,4 +1,8 @@
-{ buildPecl, lib }:
+{
+  buildPecl,
+  lib,
+  php,
+}:
 
 buildPecl rec {
   version = "3.0.0";
@@ -7,6 +11,7 @@ buildPecl rec {
   sha256 = "sha256-VTBqhHl9OZxrJpGB7EhGNPGL6hMwu9nXQFBDxZfeac0=";
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://pecl.php.net/package-info.php?package=msgpack&version=${version}";
     description = "PHP extension for interfacing with MessagePack";
     homepage = "https://github.com/msgpack/msgpack-php";
