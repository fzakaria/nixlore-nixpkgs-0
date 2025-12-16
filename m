From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix missing python3Packages with those that live on pypi
Date: Tue, 16 Dec 2025 12:26:57 +0000
Message-ID: <471179.c3660280524@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179#issuecomment-3660280524
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The insteon-panel should become a source build from git.

WIP:

```patch
diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
index dae6d98f7650..1667b58da577 100644
--- a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
+++ b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
@@ -1,8 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
+  fetchFromGitHub,
+
+  # build-system
+  nodejs,
+  yarn-berry_4,
   setuptools,
 }:
 
@@ -11,14 +14,25 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  src = fetchFromGitHub {
+    owner = "pyinsteon";
+    repo = "insteon-panel";
+    tag = version;
+    hash = "sha256-Z2I8NOuMHd9YQwkc8OvGQZaN5oGEeYW1RUITIYJFRcs=";
+    fetchSubmodules = true;
+  };
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NZwnx8tlXnsVCk4nvNjOg3cjSr2CnjqWcZG7xFTC2wA=";
+  yarnOfflineCache = yarn-berry_4.fetchYarnBerryDeps {
+    inherit src;
+    hash = "sha256-eA1pmJPKNEOFGNUUtOIrEo9J531uTSwoTP/T/OfL0fo=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    nodejs
+    yarn-berry_4.yarnBerryConfigHook
+  ];
+
+  build-system = [ setuptools ];
 
   # upstream has no tests
   doCheck = false;
