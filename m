From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-api-core: 2.29.0 -> 2.43.2
Date: Sun, 01 Nov 2026 18:35:25 +0000
Message-ID: <581875.patch.f3b78ac6c1a0@nixpkgs.nixlore.dev>
In-Reply-To: <581875@nixpkgs.nixlore.dev>
References: <581875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581875/commits/f3b78ac6c1a06ac9861ec17ab94997a5a9c1a9c1
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [original repository](https://github.com/googleapis/python-api-core)
was archived on 23 February 2026. Thus update to the new repository.
---
 .../google-api-core/default.nix               | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-core/default.nix b/pkgs/development/python-modules/google-api-core/default.nix
index ae883095f202..f8201c773c92 100644
--- a/pkgs/development/python-modules/google-api-core/default.nix
+++ b/pkgs/development/python-modules/google-api-core/default.nix
@@ -7,6 +7,7 @@
   grpcio,
   grpcio-gcp,
   grpcio-status,
+  opentelemetry-api,
   proto-plus,
   protobuf,
   pytest-asyncio,
@@ -16,29 +17,35 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-api-core";
-  version = "2.29.0";
+  version = "2.43.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "python-api-core";
-    tag = "v${version}";
-    hash = "sha256-wqDGtCYAH2f+P3zUfXgiQTePLr7a0qzUTeEc6pdCGio=";
+    repo = "google-cloud-python";
+    tag = "google-api-core-v${finalAttrs.version}";
+    hash = "sha256-sCC5tXBWQt1eeCCJP8NmmGrQvQYI7Djh4YyLR82Sfp4=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-api-core";
+
   build-system = [ setuptools ];
 
   dependencies = [
     googleapis-common-protos
     google-auth
+    opentelemetry-api
     protobuf
     proto-plus
     requests
   ];
 
-  pythonRelaxDeps = [ "protobuf" ];
+  pythonRelaxDeps = [
+    "opentelemetry-api"
+    "protobuf"
+  ];
 
   optional-dependencies = {
     async_rest = [ google-auth ] ++ google-auth.optional-dependencies.aiohttp;
@@ -88,11 +95,11 @@ buildPythonPackage rec {
       This library is not meant to stand-alone. Instead it defines common
       helpers used by all Google API clients.
     '';
-    homepage = "https://github.com/googleapis/python-api-core";
-    changelog = "https://github.com/googleapis/python-api-core/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-api-core/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       sarahec
     ];
   };
-}
+})
