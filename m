From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioinflux: modernize
Date: Sat, 22 Nov 2025 19:57:17 +0000
Message-ID: <464083.patch.50a5dd8c3a8d@nixpkgs.nixlore.dev>
In-Reply-To: <464083@nixpkgs.nixlore.dev>
References: <464083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464083/commits/50a5dd8c3a8d4e6a83d03b1c51ce8e89a3c65628
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioinflux/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
index ef5f9bcf6340..679b9ff5a3ff 100644
--- a/pkgs/development/python-modules/aioinflux/default.nix
+++ b/pkgs/development/python-modules/aioinflux/default.nix
@@ -4,20 +4,23 @@
   fetchPypi,
   aiohttp,
   ciso8601,
+  setuptools,
   pandas,
 }:
 
 buildPythonPackage rec {
   pname = "aioinflux";
   version = "0.9.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1jy5mcg9wdz546s9wdwsgkxhm2ac4dmphd9vz243db39j1m0a3bj";
+    hash = "sha256-cg0FapBprDaI+Ds1eGsjTIkK+3yaN560IeU3nh6rxcs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     ciso8601
     pandas
@@ -31,6 +34,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Asynchronous Python client for InfluxDB";
     homepage = "https://github.com/gusutabopb/aioinflux";
+    changelog = "https://github.com/gusutabopb/aioinflux/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [
       liamdiprose
