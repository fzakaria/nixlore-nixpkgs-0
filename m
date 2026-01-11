From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] sherlock: move to pyhon3Packages
Date: Sun, 11 Jan 2026 21:54:57 +0000
Message-ID: <479162.patch.f8e12698de74@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/f8e12698de74e3402ebf1752fe40e48dcd8759e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherlock/package.nix          | 86 +------------------
 .../sherlock-project/default.nix              | 81 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 84 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/development/python-modules/sherlock-project/default.nix

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index b8a8afc5c921..90fd19733661 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -1,85 +1 @@
-{
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "sherlock";
-  version = "0.16.0-unstable-2026-05-09";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sherlock-project";
-    repo = "sherlock";
-    rev = "206068dc7842665130c87e16e1535572d3d1a907";
-    hash = "sha256-QM0vHvZ1w9FtM0bGPGvMhhobPKOGQNPacVWB0caoPTw=";
-  };
-
-  patches = [
-    # Avoid hardcoding sherlock
-    ./fix-sherlock-bin-test.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/sherlock_interactives.py \
-      --replace-fail @sherlockBin@ "$out/bin/sherlock"
-    substituteInPlace sherlock_project/__init__.py \
-      --replace-fail "__version__     = get_version()" "__version__ = \"${finalAttrs.version}\""
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dependencies = with python3.pkgs; [
-    certifi
-    colorama
-    openpyxl
-    pandas
-    pysocks
-    requests
-    requests-futures
-    stem
-    torrequest
-    tomli
-  ];
-
-  build-system = with python3.pkgs; [
-    poetry-core
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share
-    cp -R ./sherlock_project $out/share
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper ${python3.interpreter} $out/bin/sherlock \
-      --add-flags "-m" \
-      --add-flags "sherlock_project" \
-      --prefix PYTHONPATH : "$PYTHONPATH:$out/share"
-  '';
-
-  nativeCheckInputs = with python3.pkgs; [
-    rstr
-    pytestCheckHook
-    jsonschema
-  ];
-
-  disabledTestMarks = [
-    # tests require internet access
-    "online"
-  ];
-
-  meta = {
-    homepage = "https://sherlockproject.xyz/";
-    description = "Hunt down social media accounts by username across social networks";
-    license = lib.licenses.mit;
-    mainProgram = "sherlock";
-    maintainers = with lib.maintainers; [ applePrincess ];
-  };
-})
+{ python3Packages }: with python3Packages; toPythonApplication sherlock-project
diff --git a/pkgs/development/python-modules/sherlock-project/default.nix b/pkgs/development/python-modules/sherlock-project/default.nix
new file mode 100644
index 000000000000..e492af333a9c
--- /dev/null
+++ b/pkgs/development/python-modules/sherlock-project/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  colorama,
+  fetchFromGitHub,
+  jsonschema,
+  nix-update-script,
+  openpyxl,
+  pandas,
+  poetry-core,
+  pysocks,
+  pytestCheckHook,
+  requests-futures,
+  requests,
+  rstr,
+  stem,
+  tomli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sherlock-project";
+  version = "0.16.0-unstable-2026-05-09";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sherlock-project";
+    repo = "sherlock";
+    rev = "206068dc7842665130c87e16e1535572d3d1a907";
+    hash = "sha256-QM0vHvZ1w9FtM0bGPGvMhhobPKOGQNPacVWB0caoPTw=";
+  };
+
+  postPatch = ''
+    substituteInPlace sherlock_project/__init__.py \
+      --replace-fail "__version__     = get_version()" "__version__ = \"${finalAttrs.version}\""
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    certifi
+    colorama
+    openpyxl
+    pandas
+    pysocks
+    requests
+    requests-futures
+    stem
+    tomli
+  ];
+
+  nativeCheckInputs = [
+    jsonschema
+    pytestCheckHook
+    rstr
+  ];
+
+  disabledTestMarks = [
+    # Tests require internet access
+    "online"
+  ];
+
+  pythonImportsCheck = [ "sherlock_project" ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hunt down social media accounts by username across social networks";
+    homepage = "https://github.com/sherlock-project/sherlock";
+    changelog = "https://github.com/sherlock-project/sherlock/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ applePrincess ];
+    mainProgram = "sherlock";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5fdb7095b1e..440f2411303d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17974,6 +17974,8 @@ self: super: with self; {
 
   shellingham = callPackage ../development/python-modules/shellingham { };
 
+  sherlock-project = callPackage ../development/python-modules/sherlock-project { };
+
   sherpa-onnx = callPackage ../development/python-modules/sherpa-onnx {
     sherpa-onnx = pkgs.sherpa-onnx.override {
       python3Packages = self;
