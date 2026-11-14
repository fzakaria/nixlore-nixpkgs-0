From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] mealie: switch to finalAttrs and structuredAttrs
Date: Sat, 14 Nov 2026 16:29:26 +0000
Message-ID: <588260.patch.4685378c98db@nixpkgs.nixlore.dev>
In-Reply-To: <588260@nixpkgs.nixlore.dev>
References: <588260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588260/commits/4685378c98db1f7c6f93126837424a447d185697
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4dc0ef762f66c73124b5e51a712d6a24979a597)
---
 pkgs/by-name/me/mealie/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 48a7a30fa2d9..5fd9680be008 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -32,6 +32,8 @@ let
     inherit version;
     src = "${src}/frontend";
 
+    __structuredAttrs = true;
+
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/frontend/yarn.lock";
       hash = "sha256-F1dhdBHfT9N1Ejk7WLyz2BbKlTPfqqEDNi7ZTL3phWY=";
@@ -45,6 +47,10 @@ let
       dart-sass
     ];
 
+    env = {
+      NUXT_TELEMETRY_DISABLED = 1;
+    };
+
     configurePhase = ''
       runHook preConfigure
 
@@ -64,7 +70,6 @@ let
     buildPhase = ''
       runHook preBuild
 
-      export NUXT_TELEMETRY_DISABLED=1
       yarn --offline generate
       runHook postBuild
     '';
@@ -88,11 +93,13 @@ let
   python = python3;
   pythonpkgs = python.pkgs;
 in
-pythonpkgs.buildPythonApplication rec {
+pythonpkgs.buildPythonApplication (finalAttrs: {
   pname = "mealie";
   inherit version src;
   pyproject = true;
 
+  __structuredAttrs = true;
+
   build-system = with pythonpkgs; [ setuptools ];
 
   nativeBuildInputs = [ makeWrapper ];
@@ -175,11 +182,11 @@ pythonpkgs.buildPythonApplication rec {
       rm -f $out/bin/*
 
       makeWrapper ${start_script} $out/bin/mealie \
-        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
+        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath finalAttrs.passthru.dependencies}" \
         --set STATIC_FILES "${frontend}"
 
       makeWrapper ${init_db} $out/libexec/init_db \
-        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
+        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath finalAttrs.passthru.dependencies}" \
         --set OUT "$out"
     '';
 
@@ -223,4 +230,4 @@ pythonpkgs.buildPythonApplication rec {
     ];
     mainProgram = "mealie";
   };
-}
+})
