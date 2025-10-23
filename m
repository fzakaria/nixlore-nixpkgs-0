From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inspect-ai: init at 0.3.140
Date: Thu, 23 Oct 2025 21:31:21 +0000
Message-ID: <455033.patch.d0edcc0813d1@nixpkgs.nixlore.dev>
In-Reply-To: <455033@nixpkgs.nixlore.dev>
References: <455033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455033/commits/d0edcc0813d1397a23d095ed7b910ae5d9c1885e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inspect-ai/default.nix     | 108 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/inspect-ai/default.nix

diff --git a/pkgs/development/python-modules/inspect-ai/default.nix b/pkgs/development/python-modules/inspect-ai/default.nix
new file mode 100644
index 000000000000..ac1dfa0242b8
--- /dev/null
+++ b/pkgs/development/python-modules/inspect-ai/default.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  setuptools,
+  setuptools-scm,
+  aioboto3,
+  aiohttp,
+  anyio,
+  beautifulsoup4,
+  boto3,
+  click,
+  debugpy,
+  docstring-parser,
+  fsspec,
+  httpx,
+  ijson,
+  jsonlines,
+  jsonpatch,
+  jsonpath-ng,
+  jsonref,
+  jsonschema,
+  mmh3,
+  nest-asyncio,
+  numpy,
+  platformdirs,
+  psutil,
+  pydantic,
+  python-dotenv,
+  pyyaml,
+  rich,
+  s3fs,
+  semver,
+  shortuuid,
+  sniffio,
+  tenacity,
+  textual,
+  typing-extensions,
+  universal-pathlib,
+  zipp,
+}:
+
+buildPythonPackage rec {
+  pname = "inspect-ai";
+  version = "0.3.140";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "inspect_ai";
+    inherit version;
+    hash = "sha256-LOyUFLU+0YfTfvBqAUAzc7yLMQu3HBzMNbNqN7MYYjI=";
+  };
+
+  build-system = [
+    hatchling
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aioboto3
+    aiohttp
+    anyio
+    beautifulsoup4
+    boto3
+    click
+    debugpy
+    docstring-parser
+    fsspec
+    httpx
+    ijson
+    jsonlines
+    jsonpatch
+    jsonpath-ng
+    jsonref
+    jsonschema
+    mmh3
+    nest-asyncio
+    numpy
+    platformdirs
+    psutil
+    pydantic
+    python-dotenv
+    pyyaml
+    rich
+    s3fs
+    semver
+    shortuuid
+    sniffio
+    tenacity
+    textual
+    typing-extensions
+    universal-pathlib
+    zipp
+  ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "inspect_ai" ];
+
+  meta = {
+    description = "Framework for large language model evaluations";
+    homepage = "https://github.com/UKGovernmentBEIS/inspect_ai";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4481f6a38c4e..877082f133b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7135,6 +7135,8 @@ self: super: with self; {
 
   insightface = callPackage ../development/python-modules/insightface { };
 
+  inspect-ai = callPackage ../development/python-modules/inspect-ai { };
+
   installer = callPackage ../development/python-modules/installer { };
 
   insteon-frontend-home-assistant =
