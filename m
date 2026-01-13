From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydocket: add missing dependency
Date: Tue, 13 Jan 2026 12:00:44 +0000
Message-ID: <479651.patch.df8f03a5c7e7@nixpkgs.nixlore.dev>
In-Reply-To: <479651@nixpkgs.nixlore.dev>
References: <479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479651/commits/df8f03a5c7e79d984cac31a93b09ff0d8f3b4ab6
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydocket/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index ba6b1ecceceb..ed3de075f92e 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -9,7 +9,6 @@
 
   # dependencies
   cloudpickle,
-  exceptiongroup,
   fakeredis,
   opentelemetry-api,
   opentelemetry-exporter-prometheus,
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
 
