From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai: 1.13.0 -> 1.14.1
Date: Wed, 08 Apr 2026 13:17:58 +0000
Message-ID: <507950.patch.0778e330e5e1@nixpkgs.nixlore.dev>
In-Reply-To: <507950@nixpkgs.nixlore.dev>
References: <507950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507950/commits/0778e330e5e15914e41db72d3b4b3aa533e79602
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 53030b0495cc..f0fbc27cc802 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -7,6 +7,7 @@
   hatchling,
 
   # dependencies
+  aiofiles,
   aiosqlite,
   appdirs,
   chromadb,
@@ -54,14 +55,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.13.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-IKtfwM9xOMNs993ggT1EejjWKixWEjDMFUuq+RXXvfQ=";
+    hash = "sha256-MwBcum9HX0emKPB0UpTCBTvZRnNP0YqU02YCEHZ4CeA=";
   };
 
   postPatch = ''
@@ -82,6 +83,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   pythonRelaxDeps = [
+    "aiofiles"
     "chromadb"
     "click"
     "json-repair"
@@ -107,6 +109,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    aiofiles
     aiosqlite
     appdirs
     chromadb
