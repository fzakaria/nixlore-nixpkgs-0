From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wandb: 0.29.0 -> 0.30.0
Date: Wed, 09 Sep 2026 08:33:56 +0000
Message-ID: <561531.patch.beb0d13c66f1@nixpkgs.nixlore.dev>
In-Reply-To: <561531@nixpkgs.nixlore.dev>
References: <561531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561531/commits/beb0d13c66f1128ab5ea9d45e0d8f5cc590ce92a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.29.0...v0.30.0

Changelog: https://github.com/wandb/wandb/blob/v0.30.0/CHANGELOG.md
---
 .../python-modules/wandb/default.nix          | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 0efde155c5cd..8296857bb556 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -25,13 +25,14 @@
   # dependencies
   click,
   opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-sdk,
   packaging,
   platformdirs,
   protobuf,
   pydantic,
   pyyaml,
   requests,
-  sentry-sdk,
   setproctitle,
   typing-extensions,
   xxhash,
@@ -73,6 +74,7 @@
   responses,
   scikit-learn,
   soundfile,
+  sweeps,
   tenacity,
   torch,
   torchvision,
@@ -80,12 +82,12 @@
 }:
 
 let
-  version = "0.29.0";
+  version = "0.30.0";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-5YkJB5uS9GalNKL+MPf5GVQX/jgWM62nxMVmdnzOXGs=";
+    hash = "sha256-4ccIM8bXbz8IkZeMBdr5zqoG7IxwwW8lb/VKIOOJWeE=";
   };
 
   wandb-xpu = rustPlatform.buildRustPackage {
@@ -95,7 +97,7 @@ let
 
     sourceRoot = "${src.name}/xpu";
 
-    cargoHash = "sha256-YKuXtttLam4NmJsJPQH8sFbj1Qs5Gc2uoFJEvTYxkew=";
+    cargoHash = "sha256-arb96ajbju/CeAglgvTjD5/omrEpigEORjXVAVSSV2Q=";
 
     checkFlags = [
       # fails in sandbox
@@ -239,13 +241,14 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     click
     opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-sdk
     packaging
     platformdirs
     protobuf
     pydantic
     pyyaml
     requests
-    sentry-sdk
     setproctitle
     typing-extensions
     xxhash
@@ -291,11 +294,12 @@ buildPythonPackage (finalAttrs: {
     responses
     scikit-learn
     soundfile
+    sweeps
     tenacity
-    versionCheckHook
     torch
     torchvision
     tqdm
+    versionCheckHook
     writableTmpDirAsHomeHook
   ];
 
@@ -308,9 +312,6 @@ buildPythonPackage (finalAttrs: {
     # Require docker access
     "tests/system_tests"
 
-    # broke somewhere between sentry-sdk 2.15.0 and 2.22.0
-    "tests/unit_tests/test_analytics/test_sentry.py"
-
     # Server connection times out under load
     "tests/unit_tests/test_wandb_login.py"
 
