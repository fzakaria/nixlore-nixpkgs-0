From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.unclecode-litellm: init at 1.81.13
Date: Fri, 03 Jul 2026 08:46:58 +0000
Message-ID: <538059.patch.acf7b12ebb6d@nixpkgs.nixlore.dev>
In-Reply-To: <538059@nixpkgs.nixlore.dev>
References: <538059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538059/commits/acf7b12ebb6d457b9823b28f01b8d209d2c59c17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-compromise fork of litellm to interface with LLM API providers

https://pypi.org/project/unclecode-litellm
---
 .../unclecode-litellm/default.nix             | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/unclecode-litellm/default.nix

diff --git a/pkgs/development/python-modules/unclecode-litellm/default.nix b/pkgs/development/python-modules/unclecode-litellm/default.nix
new file mode 100644
index 000000000000..cdf3bb42eea9
--- /dev/null
+++ b/pkgs/development/python-modules/unclecode-litellm/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  click,
+  fastuuid,
+  fetchPypi,
+  httpx,
+  importlib-metadata,
+  jinja2,
+  jsonschema,
+  nix-update-script,
+  openai,
+  pydantic,
+  python-dotenv,
+  setuptools,
+  tiktoken,
+  tokenizers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "unclecode-litellm";
+  version = "1.81.13";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "unclecode_litellm";
+    inherit (finalAttrs) version;
+    hash = "sha256-23DjTj6FnAoH8CywLqpkT4+ktOzF4vO+mli9fRw/7tw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    click
+    fastuuid
+    httpx
+    importlib-metadata
+    jinja2
+    jsonschema
+    openai
+    pydantic
+    python-dotenv
+    tiktoken
+    tokenizers
+  ];
+
+  # tests require access network
+  doCheck = false;
+
+  pythonImportsCheck = [ "litellm" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pre-compromise fork of litellm to interface with LLM API providers";
+    homepage = "https://pypi.org/project/unclecode-litellm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea234bf8c583..01b95ac9839e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21134,6 +21134,8 @@ self: super: with self; {
 
   uncertainties = callPackage ../development/python-modules/uncertainties { };
 
+  unclecode-litellm = callPackage ../development/python-modules/unclecode-litellm { };
+
   uncompresspy = callPackage ../development/python-modules/uncompresspy { };
 
   uncompyle6 = callPackage ../development/python-modules/uncompyle6 { };
