From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lupa: build from source
Date: Sun, 26 Apr 2026 17:32:09 +0000
Message-ID: <513748.patch.638f56df21de@nixpkgs.nixlore.dev>
In-Reply-To: <513748@nixpkgs.nixlore.dev>
References: <513748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513748/commits/638f56df21de50a30826ac38cfe01573e170ae61
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lupa/default.nix           | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
index 172b5e128c0f..2566c91af20b 100644
--- a/pkgs/development/python-modules/lupa/default.nix
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -1,19 +1,28 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
   cython,
-  fetchPypi,
   setuptools,
-}:
 
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  luajit,
+}:
 buildPythonPackage (finalAttrs: {
   pname = "lupa";
   version = "2.8";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-2AImQbnsjs8sXsvp9H5acOC4fEta6SG5LLAqY44KzQg=";
+  src = fetchFromGitHub {
+    owner = "scoder";
+    repo = "lupa";
+    tag = "lupa-${finalAttrs.version}";
+    hash = "sha256-JlKxisVd0sbLcmVjzyFEkbUDAornAoCWekpASl6qeY4=";
   };
 
   build-system = [
@@ -21,12 +30,24 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  env = {
+    LUPA_NO_BUNDLE = "true";
+  };
+
+  buildInputs = [
+    luajit
+  ];
+
   pythonImportsCheck = [ "lupa" ];
 
   meta = {
     description = "Lua in Python";
     homepage = "https://github.com/scoder/lupa";
-    changelog = "https://github.com/scoder/lupa/blob/lupa-${finalAttrs.version}/CHANGES.rst";
+    changelog = "https://github.com/scoder/lupa/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
