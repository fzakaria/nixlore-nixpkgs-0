From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnx: 1.22.0 -> 1.23.2
Date: Sat, 19 Sep 2026 09:33:45 +0000
Message-ID: <564853.patch.ac42cc4d1044@nixpkgs.nixlore.dev>
In-Reply-To: <564853@nixpkgs.nixlore.dev>
References: <564853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564853/commits/ac42cc4d1044725050f78f308d34241014891c5e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onnx/onnx/compare/v1.22.0...v1.23.2

Changelog: https://github.com/onnx/onnx/releases/tag/v1.23.2
---
 pkgs/by-name/on/onnx/package.nix                 | 7 +++----
 pkgs/development/python-modules/onnx/default.nix | 3 ++-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index 08d077ad8e2f..1c4cf732b9b5 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -32,19 +32,18 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "onnx";
-  version = "1.22.0";
+  version = "1.23.2";
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gc65t/VN3kdvV9tiFoOk6Sw+OZe4Udgm3VcZPP9gzpE=";
+    hash = "sha256-5o8WhE8nQbDWN2gDs+HF1wrXbMqYg5/h0FrF5y1cils=";
   };
 
-  # We can't use pythonRelaxDeps as we're not using buildPythonPackage
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "protobuf==4.25.1" "protobuf"
+      --replace-fail "protobuf==6.31.1" "protobuf"
   '';
 
   outputs = [
diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index dc1dbb36781e..e15cc7c0bb25 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage {
     ;
 
   format = "wheel";
+  __structuredAttrs = true;
 
   dontUseWheelUnpack = true;
 
@@ -61,7 +62,7 @@ buildPythonPackage {
   '';
 
   enabledTestPaths = [
-    "onnx/test"
+    "tests"
   ];
 
   __darwinAllowLocalNetworking = true;
