From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.106.2 -> 1.106.4
Date: Sun, 25 Oct 2026 22:08:18 +0000
Message-ID: <578991.patch.e16f97e3fd6f@nixpkgs.nixlore.dev>
In-Reply-To: <578991@nixpkgs.nixlore.dev>
References: <578991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578991/commits/e16f97e3fd6fdb0e0e03c43be6a6f4b3ff4a76fe
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/litellm/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 3659177d05b4..83bcd00c813d 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -12,6 +12,7 @@
   backoff,
   boto3,
   buildPythonPackage,
+  certifi,
   click,
   cryptography,
   detect-secrets,
@@ -77,14 +78,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "litellm";
-  version = "1.106.2";
+  version = "1.106.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WZP27aJWtGpvCTHQShE/ufqp/MerqTM2dTTVj1T9EfI=";
+    hash = "sha256-i/f/GLAfKjpsmKdzghA5DGpGd87BJkbKqCS4CZuCtx0=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -101,7 +102,7 @@ buildPythonPackage (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-jOR+k7iKF+/TTx2qc7vLBvIoew+bPY8c/tXeFGBywgM=";
+    hash = "sha256-Qf6LV9p6Acy1wewcqrSvJf7CMyus94CNqWtq2CMALso=";
   };
 
   patches = [
@@ -117,6 +118,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     boto3
+    certifi
     click
     fastuuid
     filelock
@@ -210,6 +212,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "aiohttp"
     "boto3"
+    "certifi"
     "click"
     "importlib-metadata"
     "jsonschema"
