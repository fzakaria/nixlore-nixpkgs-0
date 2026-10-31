From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chromadb: remove not required posthog dependency
Date: Sat, 31 Oct 2026 04:28:57 +0000
Message-ID: <581266.patch.f1c170bb4706@nixpkgs.nixlore.dev>
In-Reply-To: <581266@nixpkgs.nixlore.dev>
References: <581266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581266/commits/f1c170bb47069d7a22537f18def5c22aa8231b8a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix               | 1 +
 pkgs/development/python-modules/chromadb/default.nix | 4 ----
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index b243d5f91518..574c2e67471c 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -45,6 +45,7 @@ let
         ];
         dependencies = old.dependencies ++ [
           self.chroma-hnswlib
+          self.posthog
         ];
 
         # The base package disables additional tests, so explicitly override
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 1939b406b46c..cee16f554e1b 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -16,7 +16,6 @@
 
   # dependencies
   bcrypt,
-  build,
   fastapi,
   grpcio,
   httpx,
@@ -32,7 +31,6 @@
   opentelemetry-sdk,
   orjson,
   overrides,
-  posthog,
   pybase64,
   pydantic,
   pydantic-settings,
@@ -118,7 +116,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "fastapi"
-    "posthog"
   ];
 
   build-system = [ rustPlatform.maturinBuildHook ];
@@ -153,7 +150,6 @@ buildPythonPackage (finalAttrs: {
     opentelemetry-sdk
     orjson
     overrides
-    posthog
     pybase64
     pydantic
     pydantic-settings
