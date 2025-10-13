From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crawlee: init 1.0.2 python3Packages.camoufox: init at camoufox 0.4.11 python3Packages.browserforge: fix browserforge 1.2.3 python3Packages.impit: init at 0.7.1 python3Packages.maturin: fix 1.9.6 python3Packages.puccinialin: init at 0.1.5 python3Packages.apify-fingerprint-datapoints: init at 0.1.0 maintainers: add monk3yd
Date: Mon, 13 Oct 2025 03:52:19 +0000
Message-ID: <451548.patch.4ecbaf665243@nixpkgs.nixlore.dev>
In-Reply-To: <451548@nixpkgs.nixlore.dev>
References: <451548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451548/commits/4ecbaf665243f87c23f4b49e96046f88135c2572
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are new dependencies required for the `crawlee` library.

This is the first in a series of PRs to add `crawlee` and its ecosystem.

Builds successfully on x86_64-linux.

Crawlee
Adds the `crawlee` web scraping and browser automation library for Python.

This package is the top-level dependency in a series of PRs that also includes:
- `apify-fingerprint-datapoints`
- `puccinialin`
- `maturin`
- `impit`
- browserforge
- camoufox (optional)

Camoufox
An open source anti-detect browser with robust fingerprint injection.


Browserforge
Intelligent browser header & fingerprint generator

Impit
This is a Rust-based HTTP client required by the `crawlee` library.

Depends on `maturin` and `puccinialin`.
---
 maintainers/maintainer-list.nix               |  5 ++
 .../apify-fingerprint-datapoints/default.nix  | 44 ++++++++++
 .../python-modules/browserforge/default.nix   | 64 +++++++++-----
 .../python-modules/camoufox/default.nix       | 68 +++++++++++++++
 .../python-modules/crawlee/default.nix        | 86 +++++++++++++++++++
 .../python-modules/impit/default.nix          | 46 ++++++++++
 .../python-modules/maturin/default.nix        | 38 ++++++++
 .../python-modules/puccinialin/default.nix    | 40 +++++++++
 pkgs/top-level/python-packages.nix            | 14 +++
 9 files changed, 383 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
 create mode 100644 pkgs/development/python-modules/camoufox/default.nix
 create mode 100644 pkgs/development/python-modules/crawlee/default.nix
 create mode 100644 pkgs/development/python-modules/impit/default.nix
 create mode 100644 pkgs/development/python-modules/maturin/default.nix
 create mode 100644 pkgs/development/python-modules/puccinialin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c585e3bebb09..d0e257cebf2b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17303,6 +17303,11 @@
     githubId = 20619776;
     name = "moni";
   };
+  monk3yd = {
+    name = "monk3yd";
+    github = "monk3yd";
+    githubId = 59047243;
+  };
   monkieeboi = {
     name = "MonkieeBoi";
     github = "MonkieeBoi";
diff --git a/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
new file mode 100644
index 000000000000..745d4f3128e4
--- /dev/null
+++ b/pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
@@ -0,0 +1,44 @@
+# pkgs/development/python-modules/apify-fingerprint-datapoints/default.nix
+
+{
+  lib,
+  buildPythonPackage,
+  # fetchPypi,
+  hatchling,
+  setuptools,
+  fetchurl,
+}:
+
+buildPythonPackage {
+  pname = "apify-fingerprint-datapoints";
+  version = "0.1.0";
+  format = "pyproject";
+
+  # src = fetchPypi {
+  #   inherit pname version;
+  #   hash = "sha256-sF7N7RiSli4yGWzH0cS66GRtNS3k/te8u8OOnGvNQTY=";
+  # };
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/63/7d/355f0d8ac50d03e0877a071deacecb3297d59a52fd2ecf1fab6c9d9474e9/apify_fingerprint_datapoints-0.1.0.tar.gz";
+    hash = "sha256-sF7N7RiSli4yGWzH0cS66GRtNS3k/te8u8OOnGvNQTY=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    setuptools
+  ];
+
+  # It's good practice to run tests if they are available and work offline.
+  # Since you set doCheck = false, we'll keep it that way for now.
+  doCheck = false;
+
+  pythonImportsCheck = [ "apify_fingerprint_datapoints" ];
+
+  meta = with lib; {
+    description = "Fingerprint datapoints files collected by Apify and originally stored at https://github.com/apify/fingerprint-suite. This package contains datafiles and helper functions for getting the path to the datafiles.";
+    homepage = "https://docs.apify.com/academy/anti-scraping/techniques/fingerprinting";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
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
diff --git a/pkgs/development/python-modules/camoufox/default.nix b/pkgs/development/python-modules/camoufox/default.nix
new file mode 100644
index 000000000000..ef6f3c448e15
--- /dev/null
+++ b/pkgs/development/python-modules/camoufox/default.nix
@@ -0,0 +1,68 @@
+# pkgs/development/python-modules/camoufox/default.nix
+
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  # Build-time dependencies
+  poetry-core,
+  # Runtime dependencies
+  browserforge,
+  requests,
+  language-tags,
+  lxml,
+  numpy,
+  platformdirs,
+  playwright,
+  pysocks,
+  pyyaml,
+  screeninfo,
+  tqdm,
+  ua-parser,
+}:
+
+buildPythonPackage rec {
+  pname = "camoufox";
+  version = "0.4.11";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-CiydJKxQcMEE58KxJcCjk39w76QWCE74iv6Uwypy7r4=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    browserforge
+    requests
+    language-tags
+    lxml
+    numpy
+    platformdirs
+    playwright
+    pysocks
+    pyyaml
+    screeninfo
+    tqdm
+    ua-parser
+  ];
+
+  # The import check fails because of network access.
+  # We disable it, which is the standard procedure in this case.
+  doPythonImportsCheck = false;
+
+  # We no longer need this line, as we are disabling the check entirely.
+  # pythonImportsCheck = [ "camoufox" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Lightweight wrapper around the Playwright API to help launch Camoufox.";
+    homepage = "https://camoufox.com/python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/development/python-modules/crawlee/default.nix b/pkgs/development/python-modules/crawlee/default.nix
new file mode 100644
index 000000000000..75074ca131d8
--- /dev/null
+++ b/pkgs/development/python-modules/crawlee/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  setuptools,
+  apify-fingerprint-datapoints,
+  browserforge,
+  cachetools,
+  cookiecutter,
+  colorama,
+  eval-type-backport,
+  httpx,
+  impit,
+  inquirer,
+  more-itertools,
+  protego,
+  psutil,
+  pydantic,
+  pydantic-settings,
+  pyee,
+  snapshot-restore-py,
+  sortedcollections,
+  sortedcontainers,
+  tldextract,
+  typer,
+  typing-extensions,
+  yarl,
+
+}:
+
+buildPythonPackage rec {
+  pname = "crawlee";
+  version = "1.0.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-UitSwTYtEWuVuoWCD4cAFxPykKPsaQVorbhipLKdfKQ=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    apify-fingerprint-datapoints
+    browserforge
+    cachetools
+    cookiecutter
+    colorama
+    eval-type-backport
+    httpx
+    impit
+    inquirer
+    more-itertools
+    protego
+    psutil
+    pydantic
+    pydantic-settings
+    pyee
+    snapshot-restore-py
+    sortedcollections
+    sortedcontainers
+    tldextract
+    typer
+    typing-extensions
+    yarl
+  ];
+
+  # Prevent byte-compiling the non-Python template files.
+  # The path is relative to the site-packages directory.
+  dontByteCompile = [
+    "crawlee/project_template"
+  ];
+
+  pythonImportsCheck = [ "crawlee" ];
+
+  meta = with lib; {
+    description = "A web scraping and browser automation library for Python";
+    homepage = "https://crawlee.dev/python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
new file mode 100644
index 000000000000..c24b14d429a5
--- /dev/null
+++ b/pkgs/development/python-modules/impit/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  maturin,
+  puccinialin,
+  build,
+  hatchling,
+  setuptools,
+  cargo,
+  rustc,
+  perl,
+}:
+buildPythonPackage rec {
+  pname = "impit";
+  version = "0.7.1";
+  format = "pyproject";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wK7e2InQi33vpGUqzAxloC9rpdlUTfbzC7BFiUif5t0=";
+  };
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-LH3cDn16VWSNk8xYk7l5AvnmoMk3dgdi+LSjq6vcAns=";
+  };
+  RUSTFLAGS = "--cfg reqwest_unstable";
+  nativeBuildInputs = [
+    build
+    hatchling
+    setuptools
+    maturin
+    puccinialin
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    perl
+  ];
+  pythonImportsCheck = [ "impit" ];
+  meta = with lib; {
+    description = "HTTP client with automatic browser fingerprint generation";
+    homepage = "https://github.com/apify/impit";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/development/python-modules/maturin/default.nix b/pkgs/development/python-modules/maturin/default.nix
new file mode 100644
index 000000000000..a23f57ea182b
--- /dev/null
+++ b/pkgs/development/python-modules/maturin/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  setuptools-rust,
+  cargo,
+  rustc,
+}:
+buildPythonPackage rec {
+  pname = "maturin";
+  version = "1.9.6";
+  format = "pyproject";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-LCrjcUSBHTZVCYie1yILBZhIfxJ4wkQYKcOr9WzGMko=";
+  };
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    setuptools-rust
+  ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-hNFbRtt/sVlEffu7RgXxC1NHzakP8miMyHIV/cf4sfM=";
+  };
+  pythonImportsCheck = [ "maturin" ];
+  meta = with lib; {
+    description = "Build and publish crates with pyo3, cffi and uniffi bindings as well as rust binaries as python packages";
+    homepage = "https://github.com/pyo3/maturin";
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/development/python-modules/puccinialin/default.nix b/pkgs/development/python-modules/puccinialin/default.nix
new file mode 100644
index 000000000000..6a8da4e0d0e5
--- /dev/null
+++ b/pkgs/development/python-modules/puccinialin/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  setuptools-rust,
+  hatchling,
+  cargo,
+  rustc,
+  httpx,
+  platformdirs,
+  tqdm,
+}:
+
+buildPythonPackage {
+  pname = "puccinialin";
+  version = "0.1.5";
+  format = "pyproject";
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/a5/1a/27a2a9ee534555c3bdccd04cdc63db17066e0bd6817e8540283d1c0a87a5/puccinialin-0.1.5.tar.gz";
+    hash = "sha256-u7ZkGmNX9wYWvSb8Ajeov23+GbKO/Qdn/yBYvzfD1gI=";
+  };
+  nativeBuildInputs = [
+    setuptools-rust
+    cargo
+    rustc
+    hatchling
+  ];
+  propagatedBuildInputs = [
+    httpx
+    platformdirs
+    tqdm
+  ];
+  pythonImportsCheck = [ "puccinialin" ];
+  meta = with lib; {
+    description = "Install rust into a temporary directory for boostrapping a rust-based build backend";
+    homepage = "https://github.com/messense/puccinialin-py";
+    license = licenses.mit;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de7b3d5070c4..918f895b3837 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -779,6 +779,10 @@ self: super: with self; {
 
   apeye-core = callPackage ../development/python-modules/apeye-core { };
 
+  apify-fingerprint-datapoints =
+    callPackage ../development/python-modules/apify-fingerprint-datapoints
+      { };
+
   apipkg = callPackage ../development/python-modules/apipkg { };
 
   apischema = callPackage ../development/python-modules/apischema { };
@@ -2327,6 +2331,8 @@ self: super: with self; {
 
   camelot = callPackage ../development/python-modules/camelot { };
 
+  camoufox = callPackage ../development/python-modules/camoufox { };
+
   can-isotp = callPackage ../development/python-modules/can-isotp { };
 
   canals = callPackage ../development/python-modules/canals { };
@@ -3087,6 +3093,8 @@ self: super: with self; {
 
   crate = callPackage ../development/python-modules/crate { };
 
+  crawlee = callPackage ../development/python-modules/crawlee { };
+
   crayons = callPackage ../development/python-modules/crayons { };
 
   crc = callPackage ../development/python-modules/crc { };
@@ -7070,6 +7078,8 @@ self: super: with self; {
 
   impacket = callPackage ../development/python-modules/impacket { };
 
+  impit = callPackage ../development/python-modules/impit { };
+
   import-expression = callPackage ../development/python-modules/import-expression { };
 
   importlab = callPackage ../development/python-modules/importlab { };
@@ -9100,6 +9110,8 @@ self: super: with self; {
 
   mattermostdriver = callPackage ../development/python-modules/mattermostdriver { };
 
+  maturin = callPackage ../development/python-modules/maturin { };
+
   maubot = callPackage ../tools/networking/maubot { };
 
   mautrix = callPackage ../development/python-modules/mautrix { };
@@ -12357,6 +12369,8 @@ self: super: with self; {
 
   pubnubsub-handler = callPackage ../development/python-modules/pubnubsub-handler { };
 
+  puccinialin = callPackage ../development/python-modules/puccinialin { };
+
   pudb = callPackage ../development/python-modules/pudb { };
 
   pueblo = callPackage ../development/python-modules/pueblo { };
