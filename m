From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] devpi-server: 6.20.3 -> 6.21.0
Date: Fri, 06 Nov 2026 17:30:03 +0000
Message-ID: <584100.patch.6a44353c2efc@nixpkgs.nixlore.dev>
In-Reply-To: <584100@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100/commits/6a44353c2efc6f8f3e7d10d9a095d28b6a671dc3
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new dependencies from upstream: `lazy`, `legacy-cgi` and `ruamel-yaml`.
Remove unnecessary test exclusions.
---
 pkgs/by-name/de/devpi-server/unwrapped.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index 8034bed06763..273f4acf1451 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -15,6 +15,8 @@
   execnet,
   httpx,
   itsdangerous,
+  lazy,
+  legacy-cgi,
   packaging,
   packaging-legacy,
   passlib,
@@ -23,6 +25,7 @@
   py,
   pyramid,
   repoze-lru,
+  ruamel-yaml,
   strictyaml,
   waitress,
 
@@ -42,14 +45,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-server";
-  version = "6.20.3";
+  version = "6.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "server-${finalAttrs.version}";
-    hash = "sha256-6OoINJu8DoDCZzu/umdINH0UQXh19pQ2e6XQjJpdAYc=";
+    hash = "sha256-QDs3Ue4F5NzkqvB44R9PXctcMh1+2+CNING1l4yG2MU=";
   };
 
   postPatch = ''
@@ -69,6 +72,8 @@ buildPythonPackage (finalAttrs: {
     execnet
     httpx
     itsdangerous
+    lazy
+    legacy-cgi
     packaging
     packaging-legacy
     passlib
@@ -77,6 +82,7 @@ buildPythonPackage (finalAttrs: {
     py
     pyramid
     repoze-lru
+    ruamel-yaml
     setuptools_80
     strictyaml
     waitress
@@ -109,16 +115,6 @@ buildPythonPackage (finalAttrs: {
     "./test_devpi_server"
   ];
 
-  disabledTestPaths = [
-    "test_devpi_server/test_nginx_replica.py"
-    "test_devpi_server/test_streaming_nginx.py"
-    "test_devpi_server/test_streaming_replica_nginx.py"
-  ];
-
-  disabledTests = [
-    "test_fetch_later_deleted" # incompatible with newer pytest
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "devpi_server" ];
