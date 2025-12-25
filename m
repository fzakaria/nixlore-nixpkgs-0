From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-backup: Add `versionCheckHook`
Date: Thu, 25 Dec 2025 14:48:40 +0000
Message-ID: <474126.patch.b703359a4873@nixpkgs.nixlore.dev>
In-Reply-To: <474126@nixpkgs.nixlore.dev>
References: <474126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474126/commits/b703359a487373f91620382ea7cd9135e3c502d8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse-backup/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse-backup/package.nix b/pkgs/by-name/cl/clickhouse-backup/package.nix
index 9910bf9ed84d..aabb2a8d539b 100644
--- a/pkgs/by-name/cl/clickhouse-backup/package.nix
+++ b/pkgs/by-name/cl/clickhouse-backup/package.nix
@@ -1,11 +1,10 @@
 {
   buildGoModule,
-  clickhouse-backup,
   fetchFromGitHub,
   lib,
   ps,
   stdenv,
-  testers,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -35,9 +34,10 @@ buildGoModule rec {
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "-skip=TestParseCallback" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = clickhouse-backup;
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
 
   meta = {
     description = "Tool for easy ClickHouse backup and restore using object storage for backup files";
