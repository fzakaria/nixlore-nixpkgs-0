From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use uv-dynamic-versioning instead of patching
Date: Mon, 01 Sep 2025 09:45:09 +0000
Message-ID: <439126.patch.e87ca973b554@nixpkgs.nixlore.dev>
In-Reply-To: <439126@nixpkgs.nixlore.dev>
References: <439126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439126/commits/e87ca973b5544b9a94f62701a9247b4a0a2b7545
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dicomweb-client/default.nix      |  8 ++------
 pkgs/development/python-modules/fastmcp/default.nix |  8 ++------
 pkgs/development/python-modules/mcp/default.nix     | 13 ++++++-------
 3 files changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/dicomweb-client/default.nix b/pkgs/development/python-modules/dicomweb-client/default.nix
index 9b0d48f92fc2..5faf8e97db99 100644
--- a/pkgs/development/python-modules/dicomweb-client/default.nix
+++ b/pkgs/development/python-modules/dicomweb-client/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pythonOlder,
   hatchling,
+  uv-dynamic-versioning,
   pytestCheckHook,
   pytest-localserver,
   numpy,
@@ -25,14 +26,9 @@ buildPythonPackage rec {
     hash = "sha256-ZxeZiCw8I5+Bf266PQ6WQA8mBRC7K3/kZrmuW4l6kQU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "uv-dynamic-versioning"' "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
-  '';
-
   build-system = [
     hatchling
+    uv-dynamic-versioning
   ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index efe66eb37b1b..fcffa502451a 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -7,6 +7,7 @@
 
   # build-system
   hatchling,
+  uv-dynamic-versioning,
 
   # dependencies
   authlib,
@@ -42,14 +43,9 @@ buildPythonPackage rec {
     hash = "sha256-jIXrMyNnyPE2DUgg+sxT6LD4dTmKQglh4cFuaw179Z0=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "uv-dynamic-versioning>=0.7.0"' "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
-  '';
-
   build-system = [
     hatchling
+    uv-dynamic-versioning
   ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index b1d0db042282..42fbcaebd35b 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   hatchling,
+  uv-dynamic-versioning,
 
   # dependencies
   anyio,
@@ -50,12 +51,7 @@ buildPythonPackage rec {
     hash = "sha256-CxrUGgQfU1R87D3ZzZCHbQBMIOJRneH6CLbHS62sCaY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail ', "uv-dynamic-versioning"' "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
-  ''
-  + lib.optionalString stdenv.buildPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
     # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
     # testing this on macOS under load.
     substituteInPlace \
@@ -67,7 +63,10 @@ buildPythonPackage rec {
       --replace-fail "time.sleep(0.1)" "time.sleep(1)"
   '';
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
 
   pythonRelaxDeps = [
     "pydantic-settings"
