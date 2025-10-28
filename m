From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.scim2-tester: 0.1.14 -> 0.2.6
Date: Tue, 28 Oct 2025 12:43:15 +0000
Message-ID: <456442.patch.f5ffccaaeb77@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/f5ffccaaeb7750072a6987f4c74f6469e43f60a9
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-scim/scim2-tester/releases/tag/0.2.4
Changelog: https://github.com/python-scim/scim2-tester/releases/tag/0.2.5
Changelog: https://github.com/python-scim/scim2-tester/releases/tag/0.2.6
---
 .../python-modules/scim2-tester/default.nix   | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 0b1e5f0824ce..2d744bc95727 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -1,38 +1,45 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  hatchling,
+  pythonOlder,
+  fetchFromGitHub,
+  uv-build,
   scim2-client,
+  scim2-models,
   pytestCheckHook,
-  werkzeug,
-  scim2-server,
+  pytest-scim2-server,
   pytest-httpserver,
-  cacert,
 }:
 
 buildPythonPackage rec {
   pname = "scim2-tester";
-  version = "0.2.4";
+  version = "0.2.6";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "scim2_tester";
-    hash = "sha256-r67e3AnqhLWVmtOFDj3P2Baa2Ch3TjyHm3Ol8ZwXH/g=";
+  src = fetchFromGitHub {
+    owner = "python-scim";
+    repo = "scim2-tester";
+    tag = version;
+    hash = "sha256-PoaY3gPSm+J/C1ad81Dmn7zrbf00pies8CLmLdV+gus=";
   };
 
-  build-system = [ hatchling ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.8.9,<0.9.0' 'uv_build'
+  '';
 
-  dependencies = [ scim2-client ];
+  build-system = [ uv-build ];
+
+  dependencies = [
+    scim2-client
+    scim2-models
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    werkzeug
-    scim2-server
+    pytest-scim2-server
     pytest-httpserver
-    cacert
   ]
   ++ optional-dependencies.httpx;
 
