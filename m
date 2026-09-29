From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maubot: build frontend from source
Date: Tue, 29 Sep 2026 00:32:50 +0000
Message-ID: <568061.patch.934849ba4ae2@nixpkgs.nixlore.dev>
In-Reply-To: <568061@nixpkgs.nixlore.dev>
References: <568061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568061/commits/934849ba4ae2d872ae6a20eca41e6b7b930cb7c2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maubot/package.nix | 45 ++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/maubot/package.nix b/pkgs/by-name/ma/maubot/package.nix
index acaf6827f826..ab3988ccc9f7 100644
--- a/pkgs/by-name/ma/maubot/package.nix
+++ b/pkgs/by-name/ma/maubot/package.nix
@@ -1,6 +1,11 @@
 {
   lib,
-  fetchPypi,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
   fetchpatch,
   callPackage,
   runCommand,
@@ -11,14 +16,42 @@
 let
   python = python3;
 
+  frontend = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "maubot-frontend";
+    inherit (maubot) version src;
+
+    sourceRoot = "${finalAttrs.src.name}/maubot/management/frontend";
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${finalAttrs.src}/maubot/management/frontend/yarn.lock";
+      hash = "sha256-VBPZbtqF9u63yRgk0PObhUMvV8s7UXSs6nr87cPeLz4=";
+    };
+
+    nativeBuildInputs = [
+      yarnConfigHook
+      yarnBuildHook
+      nodejs
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mv build $out
+
+      runHook postInstall
+    '';
+  });
+
   maubot = python.pkgs.buildPythonApplication (finalAttrs: {
     pname = "maubot";
     version = "0.6.0";
     pyproject = true;
 
-    src = fetchPypi {
-      inherit (finalAttrs) pname version;
-      hash = "sha256-ZXwyctTjKg1ssYE6Ehc1s1DPhWyc08dIQ4MQz6EQXGg=";
+    src = fetchFromGitHub {
+      owner = "maubot";
+      repo = "maubot";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-kLToWYqnIw+lkmOrWAHOetoFF2usumg4Vf8F2tIlj+s=";
     };
 
     patches = [
@@ -66,6 +99,8 @@ let
     ];
 
     postInstall = ''
+      mkdir -p $out/${python.sitePackages}/maubot/management/frontend
+      ln -s ${frontend} $out/${python.sitePackages}/maubot/management/frontend/build
       rm $out/example-config.yaml
     '';
 
@@ -92,7 +127,7 @@ let
           '';
         };
 
-        inherit python;
+        inherit python frontend;
 
         plugins = callPackage ./plugins {
           maubot = maubot;
