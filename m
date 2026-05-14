From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy-iris: build from source
Date: Thu, 14 May 2026 21:10:43 +0000
Message-ID: <520209.patch.efb6a3b7beb4@nixpkgs.nixlore.dev>
In-Reply-To: <520209@nixpkgs.nixlore.dev>
References: <520209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520209/commits/efb6a3b7beb4d49826dff296dc81b64596855374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/iris.nix | 28 ++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index 0f0486ea7c2b..42d4333358aa 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -1,8 +1,11 @@
 {
   lib,
   pythonPackages,
-  fetchPypi,
+  fetchFromGitHub,
+  fetchNpmDeps,
   mopidy,
+  nodejs,
+  npmHooks,
 }:
 
 pythonPackages.buildPythonApplication (finalAttrs: {
@@ -10,12 +13,27 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   version = "3.70.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "mopidy_iris";
-    inherit (finalAttrs) version;
-    hash = "sha256-md/1blTTtjiAAb/jiLE2EfiSlIUwEga8U7OiuKa466k=";
+  src = fetchFromGitHub {
+    owner = "jaedb";
+    repo = "Iris";
+    tag = finalAttrs.version;
+    hash = "sha256-Fc0LktN8pCRnrvk9uudXu10J3XfrRbdGlcDKXFNQzmQ=";
   };
 
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-aQHq80SLaOPOANYV+aDTWC/bxfc1it5iDeRJ8L5iuEU=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  preBuild = ''
+    npm run prod
+  '';
+
   build-system = [
     pythonPackages.setuptools
   ];
