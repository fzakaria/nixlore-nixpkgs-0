From: "Adriano Caloiaro" <code@adriano.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] di-tui: 1.14.0 -> 1.15.0
Date: Thu, 23 Jul 2026 03:10:14 +0000
Message-ID: <544753.patch.fcd6f23c29fa@nixpkgs.nixlore.dev>
In-Reply-To: <544753@nixpkgs.nixlore.dev>
References: <544753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544753/commits/fcd6f23c29fa2f5f3cce58508c2fe59621c59eb3
X-GitHub-Login: acaloiaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves source from GitHub to self-hosted Gitea instance.

https://code.adriano.fyi/me/di-tui/releases/tag/v1.15.0
---
 pkgs/by-name/di/di-tui/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/di-tui/package.nix b/pkgs/by-name/di/di-tui/package.nix
index 52fb0c2c5c73..bb535015ed2b 100644
--- a/pkgs/by-name/di/di-tui/package.nix
+++ b/pkgs/by-name/di/di-tui/package.nix
@@ -2,17 +2,18 @@
   lib,
   nix-update-script,
   buildGoModule,
-  fetchFromGitHub,
+  fetchFromGitea,
 }:
 buildGoModule (finalAttrs: {
   pname = "di-tui";
-  version = "1.14.0";
+  version = "1.15.0";
 
-  src = fetchFromGitHub {
-    owner = "acaloiaro";
+  src = fetchFromGitea {
+    domain = "code.adriano.fyi";
+    owner = "me";
     repo = "di-tui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-P784Tf3XA/28PgKTr89yizKAX1MhAb4877gV7vVHBYE=";
+    hash = "sha256-3dYcecrDSfd5sP5PjkagbFt2RmhaQSVw6kMt9J7wyeM=";
   };
 
   vendorHash = "sha256-b7dG0nSjPQpjWUbOlIxWudPZWKqtq96sQaJxKvsQT9I=";
@@ -21,7 +22,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Simple terminal UI player for di.fm";
-    homepage = "https://github.com/acaloiaro/di-tui";
+    homepage = "https://code.adriano.fyi/me/di-tui";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.acaloiaro ];
     mainProgram = "di-tui";
