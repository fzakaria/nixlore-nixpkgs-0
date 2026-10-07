From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] immich: 3.2.4 -> 3.3.1
Date: Wed, 07 Oct 2026 10:53:30 +0000
Message-ID: <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
In-Reply-To: <571272@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272/commits/032dcde4fa54ffa541a0343d5581e0bbfe837a42
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Country names are now fetched from geonames too, so a new file needs to
be fetched.

In immich-machine-learning, there is a new dependency on immich-models,
which sadly does not appear to have releases.

https://github.com/immich-app/immich/releases/tag/v3.3.0
https://github.com/immich-app/immich/releases/tag/v3.3.1
---
 .../immich-machine-learning/immich-models.nix | 50 +++++++++++++++++++
 .../im/immich-machine-learning/package.nix    |  9 +++-
 pkgs/by-name/im/immich/package.nix            |  9 ++--
 3 files changed, 62 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/im/immich-machine-learning/immich-models.nix

diff --git a/pkgs/by-name/im/immich-machine-learning/immich-models.nix b/pkgs/by-name/im/immich-machine-learning/immich-models.nix
new file mode 100644
index 000000000000..03f51e11619b
--- /dev/null
+++ b/pkgs/by-name/im/immich-machine-learning/immich-models.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  immich,
+  buildPythonPackage,
+  # build-system
+  hatchling,
+  # dependencies
+  numpy,
+  onnx,
+  onnx-ir,
+  onnxscript,
+  safetensors,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "immich-models";
+  version = "0-unstable-2026-10-06";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "immich-app";
+    repo = "ml-models";
+    rev = "8bf3fd1b44b0c8608f52fb6e50ddff52826576d8";
+    hash = "sha256-HkgA6o3AM7evoMn86y+v/eGmQaPiE1nvnxWWgGIg4YQ=";
+  };
+
+  pythonRelaxDeps = [
+    "safetensors"
+  ];
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    numpy
+    onnx
+    onnx-ir
+    onnxscript
+    safetensors
+  ];
+
+  meta = {
+    description = "${immich.meta.description} (machine learning models)";
+    homepage = "https://github.com/immich-app/ml-models";
+    license = lib.licenses.agpl3Only;
+    inherit (immich.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 7415d712d716..488bf648d6ea 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -45,6 +45,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       tokenizers
       uvicorn
       rapidocr
+
+      finalAttrs.passthru.immich-models
     ]
     ++ uvicorn.optional-dependencies.standard;
 
@@ -79,8 +81,11 @@ python.pkgs.buildPythonApplication (finalAttrs: {
         --log-config-json $out/share/immich/log_conf.json"
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) immich;
+  passthru = {
+    tests = {
+      inherit (nixosTests) immich;
+    };
+    immich-models = python.pkgs.callPackage ./immich-models.nix { };
   };
 
   meta = {
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 424a050a49cb..74586cbdc256 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -86,7 +86,7 @@ let
     in
     runCommand "immich-geodata"
       {
-        outputHash = "sha256-zxMbIEFF5MA2qkAbXs4sD4EQFWfCYt8t3AaC0m0LtEY=";
+        outputHash = "sha256-otk0VysLd9qG24JLar4r0CohqJG5ESUkBb3FCvWBUg0=";
         outputHashMode = "recursive";
         nativeBuildInputs = [
           cacert
@@ -102,6 +102,7 @@ let
         curl -Lo ./cities500.zip "$url/cities500.zip"
         curl -Lo $out/admin1CodesASCII.txt "$url/admin1CodesASCII.txt"
         curl -Lo $out/admin2Codes.txt "$url/admin2Codes.txt"
+        curl -Lo $out/countryInfo.txt "$url/countryInfo.txt"
         curl -Lo $out/ne_10m_admin_0_countries.geojson \
           https://github.com/nvkelso/natural-earth-vector/raw/ca96624a56bd078437bca8184e78163e5039ad19/geojson/ne_10m_admin_0_countries.geojson
 
@@ -111,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.2.4";
+  version = "3.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -120,14 +121,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/wWep6A/ryocuGMOElcD1lOEwT6tJDdwa5HAcCZUXSs=";
+    hash = "sha256-DvuOqejdqIKaNCViUUmvNK77WqyeG01ui68NykUiEN8=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-N6eaRcJxik1wzGE1H/LnKR1JUcSc8iswPFkIGymOKVA=";
+    hash = "sha256-/HgmMv+YaWh26FIYiBlIdeObh0R5aacJx59FStxrCP0=";
   };
 
   postPatch = ''
