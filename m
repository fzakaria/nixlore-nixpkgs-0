From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydocket: 0.16.3 -> 0.16.6
Date: Tue, 13 Jan 2026 13:01:30 +0000
Message-ID: <479675.patch.98df4e87ccbe@nixpkgs.nixlore.dev>
In-Reply-To: <479675@nixpkgs.nixlore.dev>
References: <479675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479675/commits/98df4e87ccbeb75c92cea0820b7d7867809c6f52
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chrisguidry/docket/compare/0.16.3...0.16.6

Changelog: https://github.com/chrisguidry/docket/releases/tag/0.16.6
---
 pkgs/development/python-modules/pydocket/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index ba6b1ecceceb..f8cce754991b 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -9,7 +9,6 @@
 
   # dependencies
   cloudpickle,
-  exceptiongroup,
   fakeredis,
   opentelemetry-api,
   opentelemetry-exporter-prometheus,
@@ -25,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydocket";
-  version = "0.16.3";
+  version = "0.16.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "docket";
     tag = finalAttrs.version;
-    hash = "sha256-DNq+PUbh6SfazxkM7tbjEOXbh1VSJPM3jEkgn64XQ5g=";
+    hash = "sha256-elndLtFcPpXPSOCsXdmvspbTJoRBEjkPegkkk0bw2xw=";
   };
 
   build-system = [
@@ -47,7 +46,6 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     cloudpickle
-    exceptiongroup
     fakeredis
     opentelemetry-api
     opentelemetry-exporter-prometheus
@@ -60,7 +58,9 @@ buildPythonPackage (finalAttrs: {
     typer
     typing-extensions
   ]
-  ++ py-key-value-aio.optional-dependencies.memory;
+  ++ fakeredis.optional-dependencies.lua
+  ++ py-key-value-aio.optional-dependencies.memory
+  ++ py-key-value-aio.optional-dependencies.redis;
 
   pythonImportsCheck = [ "docket" ];
 
