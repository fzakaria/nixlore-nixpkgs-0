From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.97.0 -> 1.98.0
Date: Sun, 30 Aug 2026 08:58:47 +0000
Message-ID: <557939.patch.e9dd2f8dc0cc@nixpkgs.nixlore.dev>
In-Reply-To: <557939@nixpkgs.nixlore.dev>
References: <557939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557939/commits/e9dd2f8dc0cc529db57f5fa30be451549efcd08d
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 56273871efb7..d39dbf5b6d8f 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -65,14 +65,14 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.97.0";
+  version = "1.98.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${version}";
-    hash = "sha256-9nVVXRvtfxntAgSetCy66jfDpunR12DEIoQKAjSZn/4=";
+    hash = "sha256-eMquDSSlBo//huXXiys/F36O18VDjv7U1OUe7DrKhus=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -99,6 +99,7 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
+    boto3
     click
     fastuuid
     httpx
@@ -119,7 +120,6 @@ buildPythonPackage rec {
       azure-identity
       azure-storage-blob
       backoff
-      boto3
       cryptography
       expression
       fastapi
@@ -180,6 +180,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "aiohttp"
+    "boto3"
     "click"
     "importlib-metadata"
     "jsonschema"
