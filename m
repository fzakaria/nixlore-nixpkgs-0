From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krr: 1.7.1 -> 1.28.0
Date: Sat, 21 Mar 2026 21:00:18 +0000
Message-ID: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
In-Reply-To: <502031@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031/commits/4855a49b47af8c979e4650f96162121867a8e2b6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krr/package.nix | 74 ++++++++++++++++++++++++++-------
 1 file changed, 59 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
index 22df57c2f39c..eb609da4881b 100644
--- a/pkgs/by-name/kr/krr/package.nix
+++ b/pkgs/by-name/kr/krr/package.nix
@@ -1,52 +1,96 @@
 {
   lib,
-  python3,
+  python313Packages,
   fetchFromGitHub,
   testers,
   krr,
 }:
 
-python3.pkgs.buildPythonPackage (finalAttrs: {
+let
+  pythonPackages = python313Packages.overrideScope (
+    final: prev: {
+      # KRR requires Pydantic 1, which is incompatible with Python 3.14.
+      # https://github.com/robusta-dev/krr/pull/512
+      # https://github.com/pydantic/pydantic/pull/12263
+      prometrix = prev.prometrix.override { pydantic = final.pydantic_1; };
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "krr";
-  version = "1.7.1";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robusta-dev";
     repo = "krr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bc1Ql3z/UmOXE2RJYC5/sE4a3MFdE06I3HwKY+SdSlk=";
+    hash = "sha256-1wCvoqlFBgC7SSPdq13q4CjR/rJnhv5g/xrty9YUQtg=";
   };
 
   postPatch = ''
     substituteInPlace robusta_krr/__init__.py \
-      --replace-warn '1.7.0-dev' '${finalAttrs.version}'
+      --replace-fail 'dev' '${finalAttrs.version}'
 
     substituteInPlace pyproject.toml \
-      --replace-warn '1.7.0-dev' '${finalAttrs.version}' \
-      --replace-fail 'aiostream = "^0.4.5"' 'aiostream = "*"' \
-      --replace-fail 'kubernetes = "^26.1.0"' 'kubernetes = "*"' \
-      --replace-fail 'pydantic = "1.10.7"' 'pydantic = "*"' \
-      --replace-fail 'typer = { extras = ["all"], version = "^0.7.0" }' 'typer = { extras = ["all"], version = "*" }'
+      --replace-fail '1.8.2-dev' '${finalAttrs.version}'
   '';
 
-  propagatedBuildInputs = with python3.pkgs; [
-    aiostream
+  pythonRelaxDeps = [
+    # The enabled tests and import check pass with nixpkgs' versions.
+    # Exact upstream pins and ranges do not match the versions packaged by nixpkgs.
+    "idna"
+    "pandas"
+    "prometheus-api-client"
+    "prometrix"
+    "pyyaml"
+    "typing-extensions"
+    "kubernetes"
+    "numpy"
+    "typer"
+  ];
+
+  pythonRemoveDeps = [
+    # Added upstream to pin transitive dependencies for CVE remediation:
+    # https://github.com/robusta-dev/krr/commit/089285b533635015f092ecc3603416d67c1e8bcc
+    # KRR does not import them at runtime.
+    "setuptools"
+    "zipp"
+  ];
+
+  build-system = with pythonPackages; [
+    poetry-core
+  ];
+
+  dependencies = with pythonPackages; [
     alive-progress
+    cachetools
     kubernetes
     numpy
-    poetry-core
+    pandas
     prometheus-api-client
     prometrix
     pydantic_1
+    pyyaml
+    requests
     slack-sdk
+    tenacity
     typer
+    urllib3
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with pythonPackages; [
+    pytest-asyncio
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # Click no longer accepts CliRunner(mix_stderr = false).
+    # https://github.com/robusta-dev/krr/issues/544
+    "tests/test_krr.py"
+    "tests/test_runner.py"
+  ];
+
   pythonImportsCheck = [
     "robusta_krr"
   ];
@@ -65,7 +109,7 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
       reduces costs and improves performance.
     '';
     homepage = "https://github.com/robusta-dev/krr";
-    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${finalAttrs.src.rev}";
+    changelog = "https://github.com/robusta-dev/krr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "krr";
