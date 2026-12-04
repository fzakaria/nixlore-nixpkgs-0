From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.31.0 -> 0.31.3
Date: Fri, 04 Dec 2026 07:25:46 +0000
Message-ID: <597380.patch.be92a19d36ad@nixpkgs.nixlore.dev>
In-Reply-To: <597380@nixpkgs.nixlore.dev>
References: <597380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597380/commits/be92a19d36ad4690912341ea810ebc3dc37a6b2e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.31.0...v0.31.3

Changelog: https://github.com/wandb/wandb/blob/v0.31.3/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/wandb/default.nix          | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index b83337740d5c..ee91ca89b686 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -27,7 +27,7 @@
   # dependencies
   click,
   opentelemetry-api,
-  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-exporter-otlp-proto-common,
   opentelemetry-sdk,
   packaging,
   platformdirs,
@@ -60,6 +60,8 @@
   matplotlib,
   moto,
   moviepy,
+  nbconvert,
+  nbformat,
   optuna,
   pandas,
   parameterized,
@@ -79,30 +81,34 @@
   soundfile,
   sweeps,
   tenacity,
+  tomli,
   torch,
   torchvision,
   tqdm,
 }:
 
 let
-  version = "0.31.0";
+  version = "0.31.3";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-Hp0e+7Lmng7eCGz46QyrmQcAfifUjNgzuubzPT23Ns4=";
+    hash = "sha256-sLdcCfFlMK0zwjPSpZZCeXAw13QRopnkPbVYArnX3cY=";
   };
 
   wandb-symon = rustPlatform.buildRustPackage {
     pname = "wandb-symon";
-    version = "0.8.0";
+    version = "0.8.1";
     inherit src;
 
     __structuredAttrs = true;
 
     sourceRoot = "${src.name}/symon";
 
-    cargoHash = "sha256-ZMa3aGbp4AtFBmATEua+woRlI9l7nTxfrevPcoZ3s1Y=";
+    cargoHash = "sha256-3XSGt4RBT1aL6GWfy1OuemeZUcy8I6EWfXgmywRSYBQ=";
+
+    # tests/listener.rs falls back to a TCP listener on loopback
+    __darwinAllowLocalNetworking = true;
 
     checkFlags = [
       # tries to download libtpu wheel from PyPI
@@ -131,7 +137,7 @@ let
 
     sourceRoot = "${src.name}/parquet-rust-wrapper";
 
-    cargoHash = "sha256-F68Rvfc04eI/y0Z5tGtQn4zEmqLuMZGZiKEh2HMFi/g=";
+    cargoHash = "sha256-YlX5uxairWgJx1mNcJK/WKE57Qj5ypFEsUYfsINJw/k=";
 
     nativeCheckInputs = [
       # The `httpfile` tests serve a local HTTP server, but reqwest's rustls backend refuses to
@@ -257,7 +263,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     click
     opentelemetry-api
-    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-exporter-otlp-proto-common
     opentelemetry-sdk
     packaging
     platformdirs
@@ -294,6 +300,8 @@ buildPythonPackage (finalAttrs: {
     matplotlib
     moto
     moviepy
+    nbconvert
+    nbformat
     optuna
     pandas
     parameterized
@@ -313,6 +321,7 @@ buildPythonPackage (finalAttrs: {
     soundfile
     sweeps
     tenacity
+    tomli
     torch
     torchvision
     tqdm
@@ -362,7 +371,6 @@ buildPythonPackage (finalAttrs: {
     "test_registry_from_uri"
 
     # Require docker
-    "test_get_requirements_section_pyproject"
     "test_local_custom_env"
     "test_local_custom_port"
     "test_local_default"
