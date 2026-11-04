From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.edgartools: init at 5.62.1
Date: Wed, 04 Nov 2026 00:01:49 +0000
Message-ID: <582900.patch.aef508c614ca@nixpkgs.nixlore.dev>
In-Reply-To: <582900@nixpkgs.nixlore.dev>
References: <582900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582900/commits/aef508c614ca68197778357e65eaece6c7cb984a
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
index 000000000000..788c8c180281
--- /dev/null
+++ b/pkgs/development/python-modules/edgartools/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  beautifulsoup4,
+  buildPythonPackage,
+  certifi,
+  fetchFromGitHub,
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
+  src = fetchFromGitHub {
+    owner = "dgunning";
+    repo = "edgartools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Af3XXWTpi51CFh9Zn9gY/MF1CuystG1fT8VQupD3s5w=";
+  };
+
+  build-system = [ hatchling ];
+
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
index b6acbbac9a56..2735dc2b6422 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5491,6 +5491,8 @@ self: super: with self; {
 
   edalize = callPackage ../development/python-modules/edalize { };
 
+  edgartools = callPackage ../development/python-modules/edgartools { };
+
   edge-tts = callPackage ../development/python-modules/edge-tts { };
 
   editables = callPackage ../development/python-modules/editables { };
