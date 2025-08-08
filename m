From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] postgresqlPackages.wal2json: fix update script and version
Date: Fri, 08 Aug 2025 12:31:20 +0000
Message-ID: <431997.patch.20033e4dba09@nixpkgs.nixlore.dev>
In-Reply-To: <431997@nixpkgs.nixlore.dev>
References: <431997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431997/commits/20033e4dba09ed0caab750f7312141f158a22e67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67a79abc4552e5f608c2615db21fbff71a34cd57)
---
 pkgs/servers/sql/postgresql/ext/wal2json.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
index 1427ebc54ec1..44a54bf17a9e 100644
--- a/pkgs/servers/sql/postgresql/ext/wal2json.nix
+++ b/pkgs/servers/sql/postgresql/ext/wal2json.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  nix-update-script,
   nixosTests,
   postgresql,
   postgresqlBuildExtension,
@@ -8,19 +9,20 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "wal2json";
-  version = "${builtins.replaceStrings [ "_" ] [ "." ] (
-    lib.strings.removePrefix "wal2json_" finalAttrs.src.rev
-  )}";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "eulerto";
     repo = "wal2json";
-    tag = "wal2json_2_6";
+    tag = "wal2json_${lib.replaceString "." "_" finalAttrs.version}";
     hash = "sha256-+QoACPCKiFfuT2lJfSUmgfzC5MXf75KpSoc2PzPxKyM=";
   };
 
   makeFlags = [ "USE_PGXS=1" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^wal2json_(\\d+)_(\\d+)$" ];
+  };
   passthru.tests = nixosTests.postgresql.wal2json.passthru.override postgresql;
 
   meta = {
