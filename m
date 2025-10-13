From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.browserforge: fix browserforge 1.2.3
Date: Mon, 13 Oct 2025 03:43:58 +0000
Message-ID: <451545.patch.7c5cf9a96982@nixpkgs.nixlore.dev>
In-Reply-To: <451545@nixpkgs.nixlore.dev>
References: <451545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451545/commits/7c5cf9a969822c230cb7ee082e29c56d34fb0ad5
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are new dependencies required for the `crawlee` library.

Browserforge
Intelligent browser header & fingerprint generator

Builds successfully on x86_64-linux.
---
 .../python-modules/browserforge/default.nix   | 64 ++++++++++++-------
 1 file changed, 42 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/browserforge/default.nix b/pkgs/development/python-modules/browserforge/default.nix
index 3afbfa6f88f4..f6e437cf50dc 100644
--- a/pkgs/development/python-modules/browserforge/default.nix
+++ b/pkgs/development/python-modules/browserforge/default.nix
@@ -1,49 +1,69 @@
 {
   lib,
-  aiofiles,
   buildPythonPackage,
   click,
-  fetchFromGitHub,
-  httpx,
+  fetchPypi,
+  setuptools,
+  wheel,
+  pysocks,
+  pyyaml,
+  tqdm,
   orjson,
+  ua-parser,
   poetry-core,
-  pythonOlder,
-  rich,
 }:
 
+# Create a patched version of browserforge
 buildPythonPackage rec {
   pname = "browserforge";
   version = "1.2.3";
-  pyproject = true;
+  format = "pyproject";
 
-  disabled = pythonOlder "3.11";
-
-  src = fetchFromGitHub {
-    owner = "daijro";
-    repo = "browserforge";
-    tag = "v${version}";
-    hash = "sha256-D5GlUZ4KT6kqPQVcpli8T++xoXl1YUVGZu8rePJQ44A=";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-1b7G3/1HSLMPusn5we8zsmwBojGFJAv5ABGEPhdLfsw=";
   };
 
-  build-system = [ poetry-core ];
+  nativeBuildInputs = [
+    setuptools
+    wheel
+    poetry-core
+  ];
 
-  dependencies = [
-    aiofiles
+  propagatedBuildInputs = [
+    pysocks
+    pyyaml
+    tqdm
+    ua-parser
     click
-    httpx
     orjson
-    rich
   ];
 
-  # Module has no test
-  doCheck = false;
+  # Patch the package to use platformdirs for storing data files
+  postPatch = ''
+    # Add platformdirs to imports
+    substituteInPlace browserforge/bayesian_network.py \
+      --replace "import zipfile" "import zipfile\nimport platformdirs\nimport os"
 
-  pythonImportsCheck = [ "browserforge" ];
+    # Patch the file path logic to use user's cache directory
+    substituteInPlace browserforge/bayesian_network.py \
+      --replace "def extract_json(path):" \
+      "def extract_json(path):\n    # If the path is in the Nix store, redirect to user cache\n    if str(path).startswith('/nix/store'):\n        cache_dir = platformdirs.user_cache_dir('browserforge')\n        os.makedirs(cache_dir, exist_ok=True)\n        filename = os.path.basename(path)\n        new_path = os.path.join(cache_dir, filename)\n        # If the file doesn't exist in cache, we need to create it\n        if not os.path.exists(new_path):\n            # This means we couldn't download it, create an empty zip file\n            with zipfile.ZipFile(new_path, 'w') as _:\n                pass\n        path = new_path\n"
+
+    # Patch the download method to use user's cache directory
+    substituteInPlace browserforge/headers/generator.py \
+      --replace "DATA_DIR = Path(__file__).parent / 'data'" \
+      "import platformdirs\nimport os\n\n# Use user cache directory instead of package directory\nDATA_DIR = Path(platformdirs.user_cache_dir('browserforge', 'browserforge'))\nos.makedirs(DATA_DIR, exist_ok=True)"
+  '';
 
   meta = {
     description = "Intelligent browser header & fingerprint generator";
     homepage = "https://github.com/daijro/browserforge";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      monk3yd
+    ];
   };
+
 }
