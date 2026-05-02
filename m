From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.elasticsearch: 8.18.1 -> 9.3.0
Date: Sat, 02 May 2026 16:41:54 +0000
Message-ID: <515908.patch.168eaf1be561@nixpkgs.nixlore.dev>
In-Reply-To: <515908@nixpkgs.nixlore.dev>
References: <515908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515908/commits/168eaf1be5612c6ced94b79c57517b642ab0c1cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/elasticsearch-py/releases/tag/v9.3.0
---
 pkgs/development/python-modules/elasticsearch/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
index e5193c7495e4..4d0593557d5b 100644
--- a/pkgs/development/python-modules/elasticsearch/default.nix
+++ b/pkgs/development/python-modules/elasticsearch/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  anyio,
   buildPythonPackage,
   elastic-transport,
   fetchPypi,
@@ -14,17 +15,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elasticsearch";
-  version = "8.18.1";
+  version = "9.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-mYA18XqMH7p64msYPcp5fc+V24baan7LpW0xr8QPB8c=";
+    hash = "sha256-924UnAoi1cy7pYvcMMn1HPiUIxs1nvT9foObVYtZ+FY=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
+    anyio
     elastic-transport
     python-dateutil
     typing-extensions
