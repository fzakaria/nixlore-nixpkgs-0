From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages: name standalone passthru tests
Date: Sat, 10 Oct 2026 17:34:03 +0000
Message-ID: <572557.patch.cd4eb0c9523a@nixpkgs.nixlore.dev>
In-Reply-To: <572557@nixpkgs.nixlore.dev>
References: <572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572557/commits/cd4eb0c9523a6ee8bf8e098d123e93432ad32ac6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosendspin/default.nix         | 2 +-
 pkgs/development/python-modules/aiovban/default.nix             | 2 +-
 pkgs/development/python-modules/anndata/default.nix             | 2 +-
 pkgs/development/python-modules/crewai-cli/default.nix          | 2 +-
 .../python-modules/jupyter-collaboration-ui/default.nix         | 2 +-
 pkgs/development/python-modules/jupyter-docprovider/default.nix | 2 +-
 pkgs/development/python-modules/jupyter-server-ydoc/default.nix | 2 +-
 pkgs/development/python-modules/packaging/default.nix           | 2 +-
 pkgs/development/python-modules/torchlensmaker/default.nix      | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 0b3565a8acf7..1e920f38495c 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -100,7 +100,7 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     # needs manual compat testing with music-assistant (sendspin provider)
     skipBulkUpdate = true; # nixpkgs-update: no auto update
-    tests = nixosTests.music-assistant;
+    tests.music-assistant = nixosTests.music-assistant;
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/aiovban/default.nix b/pkgs/development/python-modules/aiovban/default.nix
index 5f56f697b3e9..bf441bd1862c 100644
--- a/pkgs/development/python-modules/aiovban/default.nix
+++ b/pkgs/development/python-modules/aiovban/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     "aiovban"
   ];
 
-  passthru.tests = finalAttrs.finalPackage.overrideAttrs (_: {
+  passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs (_: {
     doInstallCheck = true;
   });
 
diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 4117ac0ec2c7..896d7c4a8d21 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -149,7 +149,7 @@ buildPythonPackage (finalAttrs: {
 
   doCheck = false; # use passthru.tests instead to prevent circularity with `scanpy`
 
-  passthru.tests = finalAttrs.finalPackage.overrideAttrs {
+  passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs {
     doInstallCheck = true;
   };
 
diff --git a/pkgs/development/python-modules/crewai-cli/default.nix b/pkgs/development/python-modules/crewai-cli/default.nix
index e3a04429b1ba..ddd621bf12bb 100644
--- a/pkgs/development/python-modules/crewai-cli/default.nix
+++ b/pkgs/development/python-modules/crewai-cli/default.nix
@@ -113,7 +113,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   # Circular dependency with crewai
-  passthru.tests = finalAttrs.finalPackage.overrideAttrs (old: {
+  passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs (old: {
     nativeInstallCheckInputs = [
       aiohttp
       crewai
diff --git a/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix b/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix
index 36cfbadd9c95..31de12771b0c 100644
--- a/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   # no tests
   doCheck = false;
 
-  passthru.tests = jupyter-collaboration;
+  passthru.tests.jupyter-collaboration = jupyter-collaboration;
 
   meta = {
     description = "JupyterLab/Jupyter Notebook 7+ extension providing user interface integration for real time collaboration";
diff --git a/pkgs/development/python-modules/jupyter-docprovider/default.nix b/pkgs/development/python-modules/jupyter-docprovider/default.nix
index 5589acdb03f7..f4174cf7f557 100644
--- a/pkgs/development/python-modules/jupyter-docprovider/default.nix
+++ b/pkgs/development/python-modules/jupyter-docprovider/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   # no tests
   doCheck = false;
 
-  passthru.tests = jupyter-collaboration;
+  passthru.tests.jupyter-collaboration = jupyter-collaboration;
 
   meta = {
     description = "JupyterLab/Jupyter Notebook 7+ extension integrating collaborative shared models";
diff --git a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
index 82001c4abf1b..ef83b1d0f3b2 100644
--- a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
   # no tests
   doCheck = false;
 
-  passthru.tests = jupyter-collaboration;
+  passthru.tests.jupyter-collaboration = jupyter-collaboration;
 
   meta = {
     description = "Jupyter-server extension integrating collaborative shared models";
diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
index 25e98c490a21..19dc21b1cb5f 100644
--- a/pkgs/development/python-modules/packaging/default.nix
+++ b/pkgs/development/python-modules/packaging/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
   # Prevent circular dependency with pytest
   doCheck = false;
 
-  passthru.tests = packaging.overridePythonAttrs (_: {
+  passthru.tests.pytest = packaging.overridePythonAttrs (_: {
     doCheck = true;
   });
 
diff --git a/pkgs/development/python-modules/torchlensmaker/default.nix b/pkgs/development/python-modules/torchlensmaker/default.nix
index 0b6db3a677f5..8f5968f94800 100644
--- a/pkgs/development/python-modules/torchlensmaker/default.nix
+++ b/pkgs/development/python-modules/torchlensmaker/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   passthru = {
-    tests = callPackage ./tests { };
+    tests.landscape = callPackage ./tests { };
 
     # nix-shell -A python3Packages.torchlensmaker.pyEnv
     pyEnv = python.withPackages (
