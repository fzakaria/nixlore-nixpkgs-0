From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edgartools: init at 5.62.1
Date: Wed, 04 Nov 2026 00:02:53 +0000
Message-ID: <582901.patch.d18e181e1403@nixpkgs.nixlore.dev>
In-Reply-To: <582901@nixpkgs.nixlore.dev>
References: <582901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582901/commits/d18e181e14035c3cad9187fee4b05f3fe7f64f71
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/edgartools/default.nix     | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/edgartools/default.nix

diff --git a/pkgs/development/python-modules/edgartools/default.nix b/pkgs/development/python-modules/edgartools/default.nix
new file mode 100644
index 000000000000..d0d653c11a53
--- /dev/null
+++ b/pkgs/development/python-modules/edgartools/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  beautifulsoup4,
+  buildPythonPackage,
+  certifi,
+  fetchPypi,
+  hatchling,
+  httpx,
+  httpxthrottlecache,
+  humanize,
+  jinja2,
+  lxml,
+  nest-asyncio,
+  orjson,
+  pandas,
+  pyarrow,
+  pydantic,
+  pyrate-limiter,
+  rank-bm25,
+  rapidfuzz,
+  rich,
+  stamina,
+  tabulate,
+  textdistance,
+  tqdm,
+  truststore,
+  unidecode,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "edgartools";
+  version = "5.62.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ToxP6B9rgtAaaySnCdT1/hZfRxxnFgLZJMc5awclNAg=";
+  };
+
+  build-system = [ hatchling ];
+
+  # nixpkgs ships an older certifi than upstream's floor; edgartools only uses
+  # it through httpx's default CA bundle.
+  pythonRelaxDeps = [ "certifi" ];
+
+  dependencies = [
+    beautifulsoup4
+    certifi
+    httpx
+    httpxthrottlecache
+    humanize
+    jinja2
+    lxml
+    nest-asyncio
+    orjson
+    pandas
+    pyarrow
+    pydantic
+    pyrate-limiter
+    rank-bm25
+    rapidfuzz
+    rich
+    stamina
+    tabulate
+    textdistance
+    tqdm
+    truststore
+    unidecode
+  ];
+
+  # Importing `edgar` creates ~/.edgar; give the check a writable HOME.
+  preInstallCheck = ''
+    export HOME="$TMPDIR"
+  '';
+
+  pythonImportsCheck = [ "edgar" ];
+
+  meta = {
+    description = "Python library for accessing SEC EDGAR filings";
+    homepage = "https://github.com/dgunning/edgartools";
+    changelog = "https://github.com/dgunning/edgartools/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa03991a627b..a469f65261b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5491,6 +5491,8 @@ self: super: with self; {
 
   edge-tts = callPackage ../development/python-modules/edge-tts { };
 
+  edgartools = callPackage ../development/python-modules/edgartools { };
+
   editables = callPackage ../development/python-modules/editables { };
 
   editdistance = callPackage ../development/python-modules/editdistance { };
