From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.scim2-client: 0.6.1 -> 0.7.3
Date: Tue, 28 Oct 2025 12:43:18 +0000
Message-ID: <456442.patch.9e680f10f511@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/9e680f10f511af9cef280938cfa37505a0dcbfaf
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-scim/scim2-client/releases/tag/0.7.3
---
 .../python-modules/scim2-client/default.nix   | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-client/default.nix b/pkgs/development/python-modules/scim2-client/default.nix
index e3b4245db7b1..011338a01859 100644
--- a/pkgs/development/python-modules/scim2-client/default.nix
+++ b/pkgs/development/python-modules/scim2-client/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  hatchling,
+  fetchFromGitHub,
+  uv-build,
   scim2-models,
   pytestCheckHook,
   portpicker,
@@ -16,17 +16,23 @@
 
 buildPythonPackage rec {
   pname = "scim2-client";
-  version = "0.6.1";
+  version = "0.7.3";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "scim2_client";
-    hash = "sha256-5XOUOKf0vYHkewY22x5NQdhICXCd+EftKhsxtQurgHQ=";
+  src = fetchFromGitHub {
+    owner = "python-scim";
+    repo = "scim2-client";
+    tag = version;
+    hash = "sha256-jw8Dp/PekM0JrgxRkN+A896O2twkSDxQpsGsljJFdB0=";
   };
 
-  build-system = [ hatchling ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.8.9,<0.9.0' 'uv_build'
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [ scim2-models ];
 
@@ -41,12 +47,6 @@ buildPythonPackage rec {
   ]
   ++ optional-dependencies.httpx;
 
-  # Werkzeug returns 500, didn't deem it worth it to investigate
-  disabledTests = [
-    "test_search_request"
-    "test_query_dont_check_request_payload"
-  ];
-
   pythonImportsCheck = [ "scim2_client" ];
 
   optional-dependencies = {
