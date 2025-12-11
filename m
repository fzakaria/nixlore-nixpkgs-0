From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] devpi-server: modern packaging conventions
Date: Thu, 11 Dec 2025 10:49:42 +0000
Message-ID: <469865.patch.74ac585d336f@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865/commits/74ac585d336fabb1d88d2213f984d8a5f43ffeeb
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-server/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 659c48dac9e0..d679cd3e9b7c 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -37,8 +37,6 @@ buildPythonApplication (finalAttrs: {
   version = "6.17.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
@@ -48,17 +46,12 @@ buildPythonApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
-  postPatch = ''
-    substituteInPlace tox.ini \
-      --replace "--flake8" ""
-  '';
-
-  nativeBuildInputs = [
+  buildSystem = [
     setuptools
     setuptools-changelog-shortener
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     appdirs
     defusedxml
@@ -107,7 +100,7 @@ buildPythonApplication (finalAttrs: {
     "test_devpi_server/test_streaming_replica_nginx.py"
   ];
   disabledTests = [
-    "test_fetch_later_deleted"
+    "test_fetch_later_deleted" # incompatible with newer pytest
   ];
 
   __darwinAllowLocalNetworking = true;
