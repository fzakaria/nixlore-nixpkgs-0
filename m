From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openfga: enable tests
Date: Sat, 17 Oct 2026 06:12:11 +0000
Message-ID: <575139.patch.e2a3b30e9809@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/e2a3b30e9809f3bfe684e5099ee6d622beee1faa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openfga/package.nix | 34 +++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 365f001970a3..54b58b6f6aec 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -37,8 +37,38 @@ buildGoModule (finalAttrs: {
       "-X ${buildInfoPkg}.Date=19700101"
     ];
 
-  # Tests depend on docker
-  doCheck = false;
+  # tests that start mysql and postgres containers through docker
+  excludedPackages = [
+    "pkg/storage/mysql"
+    "pkg/storage/postgres"
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestCheckMySQL"
+        "TestCheckPostgres"
+        "TestContainerLifecycle_PullAndExec"
+        "TestExecCommand_Fail"
+        "TestListObjectsMySQL"
+        "TestListObjectsPostgres"
+        "TestListUsersMySQL"
+        "TestListUsersPostgres"
+        "TestMatrixMysql"
+        "TestMatrixPostgres"
+        "TestMigrateCommandRollbacks"
+        "TestPullImage"
+        "TestReleasesConnections"
+        "TestServerMetricsReporting"
+        "TestServerNotReadyDueToDatastoreRevision"
+        "TestServerWithMySQLDatastore"
+        "TestServerWithMySQLDatastoreAndExplicitCredentials"
+        "TestServerWithPostgresDatastore"
+        "TestServerWithPostgresDatastoreAndExplicitCredentials"
+        "TestValidationResult"
+      ];
+    in
+    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})$" ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd openfga \
