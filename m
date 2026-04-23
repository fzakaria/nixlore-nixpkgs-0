From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cohere: add optional dependencies
Date: Thu, 23 Apr 2026 01:28:10 +0000
Message-ID: <512614.patch.2d16a0d52dc7@nixpkgs.nixlore.dev>
In-Reply-To: <512614@nixpkgs.nixlore.dev>
References: <512614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512614/commits/2d16a0d52dc741e567414532a8e8239bcaa95bc8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cohere 6.x introduced new optional dependency groups (aiohttp and oci)
in pyproject.toml, and dropped httpx-sse from its core dependencies.
Expose the new extras through `optional-dependencies` and remove the
obsolete httpx-sse dependency along with its relaxation entry.

Addresses review feedback on https://github.com/NixOS/nixpkgs/pull/508147.
---
 .../development/python-modules/cohere/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index 4ea3cd5bcdfa..c1d4d8d169d2 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -9,13 +9,17 @@
   # dependencies
   fastavro,
   httpx,
-  httpx-sse,
   pydantic,
   pydantic-core,
   requests,
   tokenizers,
   types-requests,
   typing-extensions,
+
+  # optional-dependencies
+  aiohttp,
+  httpx-aiohttp,
+  oci,
 }:
 
 buildPythonPackage rec {
@@ -35,7 +39,6 @@ buildPythonPackage rec {
   dependencies = [
     fastavro
     httpx
-    httpx-sse
     pydantic
     pydantic-core
     requests
@@ -44,7 +47,13 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  pythonRelaxDeps = [ "httpx-sse" ];
+  optional-dependencies = {
+    aiohttp = [
+      aiohttp
+      httpx-aiohttp
+    ];
+    oci = [ oci ];
+  };
 
   # tests require CO_API_KEY
   doCheck = false;
