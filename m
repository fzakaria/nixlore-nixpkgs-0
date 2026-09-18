From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] treewide: disable python bulk updater for monorepo devpi/devpi
Date: Fri, 18 Sep 2026 19:11:57 +0000
Message-ID: <564691.patch.e429c6c7571e@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/e429c6c7571ed1107d4428b9bedbaafc47fce552
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devpi-server/unwrapped.nix    | 21 +++++++++++--------
 .../python-modules/devpi-common/default.nix   |  5 +++++
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index a2dff27c8159..d1c8f16b83bf 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -123,16 +123,19 @@ buildPythonPackage (finalAttrs: {
     "devpi_server"
   ];
 
-  passthru.tests = {
-    devpi-server = nixosTests.devpi-server;
-    version = testers.testVersion {
-      package = devpi-server;
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    tests = {
+      devpi-server = nixosTests.devpi-server;
+      version = testers.testVersion {
+        package = devpi-server;
+      };
+    };
+    # devpi uses a monorepo for server, common, client and web
+    updateScript = gitUpdater {
+      rev-prefix = "server-";
     };
-  };
-
-  # devpi uses a monorepo for server, common, client and web
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "server-";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index a6f22ae981bb..25777bb64fe6 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "devpi_common" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     homepage = "https://github.com/devpi/devpi";
     description = "Utilities jointly used by devpi-server and devpi-client";
