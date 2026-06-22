From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaggle: 1.8.3 -> 2.2.2
Date: Mon, 22 Jun 2026 18:04:35 +0000
Message-ID: <534326.patch.0a85952bbb82@nixpkgs.nixlore.dev>
In-Reply-To: <534326@nixpkgs.nixlore.dev>
References: <534326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534326/commits/0a85952bbb82a09ba4c801a367734390210526fc
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modernise and add new maintainer.
---
 .../python-modules/kaggle/default.nix         | 61 +++++++++++--------
 1 file changed, 34 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 07d04f48de9e..8076b3822d0a 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -1,47 +1,48 @@
 {
   bleach,
   buildPythonPackage,
-  certifi,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
+  jupytext,
   kagglesdk,
   lib,
   packaging,
+  protobuf,
   python-dateutil,
+  python-dotenv,
   python-slugify,
+  pytestCheckHook,
   requests,
   six,
   tqdm,
   urllib3,
-  protobuf,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "kaggle";
-  version = "1.8.3";
+  version = "2.2.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MzXaV1KuKEPDqgUjt6ftkajdVQXBnLQDH51XZRw0YQY=";
+  src = fetchFromGitHub {
+    owner = "Kaggle";
+    repo = "kaggle-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LPeJxjxyeRHElU4y1JiG0zTX5NFlrrnwP6ZYdYkR8mo=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRemoveDeps = [
-    "black"
-    "mypy"
-    "types-requests"
-    "types-tqdm"
-  ];
-
   dependencies = [
     bleach
-    certifi
+    jupytext
     kagglesdk
     packaging
     protobuf
     python-dateutil
+    python-dotenv
     python-slugify
     requests
     six
@@ -49,20 +50,26 @@ buildPythonPackage rec {
     urllib3
   ];
 
-  # Tests try to access the network.
-  checkPhase = ''
-    export HOME="$TMP"
-    mkdir -p "$HOME/.kaggle/"
-    echo '{"username":"foobar","key":"00000000000000000000000000000000"}' > "$HOME/.kaggle/kaggle.json"
-    $out/bin/kaggle --help > /dev/null
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    # kaggle creates its config dir at import time; needs a writable HOME.
+    writableTmpDirAsHomeHook
+  ];
+
+  # kaggle authenticates at import time; fake creds for the offline checks.
+  env = {
+    KAGGLE_USERNAME = "nixos-test";
+    KAGGLE_KEY = "00000000000000000000000000000000";
+  };
+
   pythonImportsCheck = [ "kaggle" ];
 
   meta = {
-    description = "Official API for https://www.kaggle.com, accessible using a command line tool implemented in Python 3";
+    description = "Official Kaggle CLI";
     mainProgram = "kaggle";
-    homepage = "https://github.com/Kaggle/kaggle-api";
+    homepage = "https://github.com/Kaggle/kaggle-cli";
+    changelog = "https://github.com/Kaggle/kaggle-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ daniel-fahey ];
   };
-}
+})
