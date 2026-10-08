From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb: allow overriding versions.json
Date: Thu, 08 Oct 2026 10:03:55 +0000
Message-ID: <571669.patch.a41611c8cc4c@nixpkgs.nixlore.dev>
In-Reply-To: <571669@nixpkgs.nixlore.dev>
References: <571669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571669/commits/a41611c8cc4c7f118fc48dc78747574e1c532c2f
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding the versions.json is the easiest way to support any
git revision defined by the downstream consumer.
---
 pkgs/by-name/du/duckdb/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 555ba3a1cf12..44a33297fa8e 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -6,6 +6,7 @@
   ninja,
   openssl,
   python3,
+  versionsJson ? ./versions.json,
   versionCheckHook,
 }:
 
@@ -32,7 +33,7 @@ let
           "i686";
     in
     "${os}_${arch}${lib.optionalString stdenv.hostPlatform.isMusl "_musl"}${lib.optionalString stdenv.hostPlatform.isMinGW "_mingw"}";
-  versions = lib.importJSON ./versions.json;
+  versions = lib.importJSON versionsJson;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "duckdb";
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (versions) hash;
     owner = "duckdb";
     repo = "duckdb";
-    tag = "v${finalAttrs.version}";
+    rev = "${finalAttrs.rev}";
   };
 
   outputs = [
