From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.devpi-server: 6.19.2 -> 6.20.3
Date: Tue, 18 Aug 2026 19:12:39 +0000
Message-ID: <554025.patch.cbffac11626b@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/cbffac11626b7d798937e2b2eb4441eb2a614243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/devpi/devpi/blob/server-6.20.3/server/CHANGELOG
---
 pkgs/by-name/de/devpi-server/unwrapped.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index a2dff27c8159..3d3186e74711 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -57,11 +57,9 @@ buildPythonPackage (finalAttrs: {
       --replace-fail '"setuptools_changelog_shortener",' ""
   '';
 
-  sourceRoot = "${finalAttrs.src.name}/server";
+  pythonRelaxDeps = [ "cryptography" ];
 
-  build-system = [
-    setuptools_80
-  ];
+  sourceRoot = "${finalAttrs.src.name}/server";
 
   dependencies = [
     aiohttp
@@ -102,26 +100,28 @@ buildPythonPackage (finalAttrs: {
     export PATH=$PATH:$out/bin
     export HOME=$TMPDIR
   '';
+
   pytestFlags = [
     "-rfsxX"
   ];
+
   enabledTestPaths = [
     "./test_devpi_server"
   ];
+
   disabledTestPaths = [
     "test_devpi_server/test_nginx_replica.py"
     "test_devpi_server/test_streaming_nginx.py"
     "test_devpi_server/test_streaming_replica_nginx.py"
   ];
+
   disabledTests = [
     "test_fetch_later_deleted" # incompatible with newer pytest
   ];
 
   __darwinAllowLocalNetworking = true;
 
-  pythonImportsCheck = [
-    "devpi_server"
-  ];
+  pythonImportsCheck = [ "devpi_server" ];
 
   passthru.tests = {
     devpi-server = nixosTests.devpi-server;
@@ -137,7 +137,6 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     homepage = "http://doc.devpi.net";
-    description = "Github-style pypi index server and packaging meta tool";
     changelog = "https://github.com/devpi/devpi/blob/${finalAttrs.src.tag}/server/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
