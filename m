From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] devpi-server: 6.15.0 -> 6.17.0
Date: Thu, 11 Dec 2025 10:49:39 +0000
Message-ID: <469865.patch.9db8fdb4531e@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865/commits/9db8fdb4531e653fcab836d6078fc77850b1133f
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-server/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 2433a8075e82..1f64b5ad3961 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -23,6 +23,7 @@
   pytestCheckHook,
   repoze-lru,
   setuptools,
+  setuptools-changelog-shortener,
   strictyaml,
   waitress,
   webtest,
@@ -33,7 +34,7 @@
 
 buildPythonApplication rec {
   pname = "devpi-server";
-  version = "6.15.0";
+  version = "6.17.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -42,7 +43,7 @@ buildPythonApplication rec {
     owner = "devpi";
     repo = "devpi";
     rev = "server-${version}";
-    hash = "sha256-tKR1xZju5bDbFu8t3SunTM8FlaXodSm/OjJ3Jfl7Dzk=";
+    hash = "sha256-YavMvPJQXKyyq+ql5BNUlfRXPsTV2ASzaUCMgyvwT0Y=";
   };
 
   sourceRoot = "${src.name}/server";
@@ -54,6 +55,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [
     setuptools
+    setuptools-changelog-shortener
   ];
 
   propagatedBuildInputs = [
@@ -105,12 +107,7 @@ buildPythonApplication rec {
     "test_devpi_server/test_streaming_replica_nginx.py"
   ];
   disabledTests = [
-    "root_passwd_hash_option"
-    "TestMirrorIndexThings"
-    "test_auth_mirror_url_no_hash"
-    "test_auth_mirror_url_with_hash"
-    "test_auth_mirror_url_hidden_in_logs"
-    "test_simplelinks_timeout"
+    "test_fetch_later_deleted"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -126,7 +123,7 @@ buildPythonApplication rec {
     };
   };
 
-  # devpi uses a monorepo for server,common,client and web
+  # devpi uses a monorepo for server, common, client and web
   passthru.updateScript = gitUpdater {
     rev-prefix = "server-";
   };
