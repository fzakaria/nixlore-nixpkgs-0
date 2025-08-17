From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-datacatalog: use gitUpdater due to monorepo
Date: Sun, 17 Aug 2025 23:11:16 +0000
Message-ID: <434581.patch.69e1c781d931@nixpkgs.nixlore.dev>
In-Reply-To: <434581@nixpkgs.nixlore.dev>
References: <434581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434581/commits/69e1c781d9312c432eb58a817e714b163722a230
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-datacatalog/default.nix            | 13 +++++++------
 quash                                               |  7 +++++++
 2 files changed, 14 insertions(+), 6 deletions(-)
 create mode 100644 quash

diff --git a/pkgs/development/python-modules/google-cloud-datacatalog/default.nix b/pkgs/development/python-modules/google-cloud-datacatalog/default.nix
index de60cd24d2a3..6f23073e7ab6 100644
--- a/pkgs/development/python-modules/google-cloud-datacatalog/default.nix
+++ b/pkgs/development/python-modules/google-cloud-datacatalog/default.nix
@@ -2,11 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   google-api-core,
   grpc-google-iam-v1,
   libcst,
   mock,
-  nix-update-script,
   proto-plus,
   protobuf,
   pytest-asyncio,
@@ -47,11 +47,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.cloud.datacatalog" ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "google-cloud-datacatalog-v([0-9.]+)"
-    ];
+  passthru = {
+    # python update script sets the wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "google-cloud-datacatalog-v";
+    };
   };
 
   meta = {
diff --git a/quash b/quash
new file mode 100644
index 000000000000..14220da09685
--- /dev/null
+++ b/quash
@@ -0,0 +1,7 @@
+[1m[38;5;2m@[0m  [1m[38;5;13mr[38;5;8mstluyuq[39m [38;5;3mseclark@nextquestion.net[39m [38;5;14m2025-08-21 16:50:29[39m [38;5;12m37[38;5;8m337e31[39m[0m
+│  [1m[38;5;3m(no description set)[39m[0m
+○  [1m[38;5;5mp[0m[38;5;8mowlmqll[39m [38;5;3mseclark@nextquestion.net[39m [38;5;6m2025-08-17 16:07:21[39m [38;5;5mdatacatalog-updater[39m [38;5;2mgit_head()[39m [1m[38;5;4m3a[0m[38;5;8m5998af[39m
+│  python3Packages.google-cloud-datacatalog: use gitUpdater due to monorepo
+[1m[38;5;14m◆[0m  [1m[38;5;5mv[0m[38;5;8mrkxnlny[39m [38;5;3mpyrox@pyrox.dev[39m [38;5;6m2025-08-17 07:58:20[39m [1m[38;5;4m32[0m[38;5;8me53310[39m
+│  [38;5;2m(empty)[39m dendrite: 0.14.1 -> 0.15.2 (#433879)
+~
