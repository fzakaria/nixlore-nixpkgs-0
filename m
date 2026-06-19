From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] wip: fiduswriter: chdir output so static files are
Date: Fri, 19 Jun 2026 10:45:29 +0000
Message-ID: <533259.patch.16df798eb31a@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/16df798eb31ae83359289d97ac02fd8f77d571d9
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

detected properly and clean up frontend.
---
 pkgs/by-name/fi/fiduswriter/frontend.nix | 15 ++++-----------
 pkgs/by-name/fi/fiduswriter/package.nix  |  7 +++++++
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fi/fiduswriter/frontend.nix b/pkgs/by-name/fi/fiduswriter/frontend.nix
index d35f129609f1..8f6e16fd2fb1 100644
--- a/pkgs/by-name/fi/fiduswriter/frontend.nix
+++ b/pkgs/by-name/fi/fiduswriter/frontend.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  python3Packages,
   fiduswriter,
   fetchPnpmDeps,
 
@@ -9,10 +8,8 @@
   nodejs,
   pnpmConfigHook,
   pnpm_11,
-  makeWrapper,
-  rsync,
-
   python3,
+  rsync,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,10 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     ;
   __structuredAttrs = true;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=82.0.1" "setuptools"
-
+  postPatch = fiduswriter.postPatch or "" + ''
     # Upstream uses a `package.json5` file for multiple components, each with
     # its own dependencies. To merge all of them into a single `package.json`
     # and get the associated lockfile, run: `python manage.py npm_install`
@@ -64,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     rsync
   ];
 
+  env.PYTHONPATH = "${fiduswriter.passthru.pythonPath}";
+
   preBuild = ''
     pushd fiduswriter || true
     cp configuration-default.py configuration.py
@@ -72,9 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
-  env.FIDUS_OUT_DIR = "${placeholder "out"}/${python3Packages.python.sitePackages}";
-  env.PYTHONPATH = "${fiduswriter.passthru.pythonPath}";
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index ad47207b445f..27a23cb82211 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -118,6 +118,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   env.PYTHONPATH = "${finalAttrs.passthru.pythonPath}";
 
   makeWrapperArgs = [
+    "--chdir"
+    "${finalAttrs.env.FIDUS_OUT_DIR}/fiduswriter"
+
+    "--set"
+    "STATIC_ROOT"
+    "${finalAttrs.passthru.frontend}/static-collected"
+
     "--prefix"
     "PYTHONPATH"
     ":"
