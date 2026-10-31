From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.scim2-client: 0.7.5 -> 0.14.1
Date: Sat, 31 Oct 2026 18:52:19 +0000
Message-ID: <581494.patch.02e5a55e052e@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/02e5a55e052e1e08d273c75dc07ab89ee720c26e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-scim/scim2-client/compare/0.7.5...0.14.1

Changelog: https://github.com/python-scim/scim2-client/releases/tag/0.14.1
---
 .../python-modules/scim2-client/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-client/default.nix b/pkgs/development/python-modules/scim2-client/default.nix
index cb98b3bdbc6c..cf6fc2316448 100644
--- a/pkgs/development/python-modules/scim2-client/default.nix
+++ b/pkgs/development/python-modules/scim2-client/default.nix
@@ -9,14 +9,14 @@
   pytest-httpserver,
   pytest-asyncio,
   scim2-server,
-  httpx,
+  httpx2,
   werkzeug,
   cacert,
 }:
 
 buildPythonPackage rec {
   pname = "scim2-client";
-  version = "0.7.5";
+  version = "0.14.1";
 
   pyproject = true;
 
@@ -24,12 +24,12 @@ buildPythonPackage rec {
     owner = "python-scim";
     repo = "scim2-client";
     tag = version;
-    hash = "sha256-vySSYdCd7O7wDB3NDzGizhREwBJQdLfaXk6edJ1HqGE=";
+    hash = "sha256-1or/+rRZat53znkT9db2uanEIILMyNfa8u354dvm424=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.8.9,<0.9.0' 'uv_build'
+      --replace-fail 'uv_build>=0.12.13,<0.14.0' 'uv_build'
   '';
 
   build-system = [ uv-build ];
@@ -41,16 +41,19 @@ buildPythonPackage rec {
     portpicker
     pytest-httpserver
     pytest-asyncio
-    scim2-server
+    (scim2-server.overridePythonAttrs {
+      # Avoid circular dependency
+      doCheck = false;
+    })
     werkzeug
     cacert
   ]
-  ++ optional-dependencies.httpx;
+  ++ optional-dependencies.httpx2;
 
   pythonImportsCheck = [ "scim2_client" ];
 
   optional-dependencies = {
-    httpx = [ httpx ];
+    httpx2 = [ httpx2 ];
     werkzeug = [ werkzeug ];
   };
 
