From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.label-studio-sdk: init at 2.0.17
Date: Tue, 17 Feb 2026 11:57:15 +0000
Message-ID: <491371.patch.2e1ea4a2f8f3@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/2e1ea4a2f8f37f7e1c10308b8f58d886b16b13df
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../label-studio-sdk/default.nix              | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/label-studio-sdk/default.nix

diff --git a/pkgs/development/python-modules/label-studio-sdk/default.nix b/pkgs/development/python-modules/label-studio-sdk/default.nix
new file mode 100644
index 000000000000..a5364f35a9ef
--- /dev/null
+++ b/pkgs/development/python-modules/label-studio-sdk/default.nix
@@ -0,0 +1,88 @@
+{
+  appdirs,
+  buildPythonPackage,
+  datamodel-code-generator,
+  fetchFromGitHub,
+  httpx,
+  ijson,
+  jsf,
+  jsonschema,
+  lib,
+  lxml,
+  nix-update-script,
+  nltk,
+  numpy,
+  opencv-python-headless,
+  pandas,
+  pillow,
+  poetry-core,
+  pydantic,
+  pydantic-core,
+  pyjwt,
+  pytestCheckHook,
+  pytest-asyncio,
+  requests,
+  requests-mock,
+  typing-extensions,
+  ujson,
+  urllib3,
+  writableTmpDirAsHomeHook,
+  xmljson,
+}:
+
+buildPythonPackage rec {
+  pname = "label_studio_sdk";
+  version = "2.0.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "HumanSignal";
+    repo = "label-studio-sdk";
+    tag = version;
+    hash = "sha256-kC1fP7qBQB0dJA8yQecPZB7cS6Vw9Cc8Y/3j2A6TyOw=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pillow
+    appdirs
+    datamodel-code-generator
+    httpx
+    ijson
+    jsf
+    jsonschema
+    lxml
+    nltk
+    numpy
+    opencv-python-headless
+    pandas
+    pydantic
+    pydantic-core
+    pyjwt
+    requests
+    requests-mock
+    typing-extensions
+    ujson
+    urllib3
+    xmljson
+  ];
+
+  pythonRelaxDeps = [ "datamodel-code-generator" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convenient access to the Label Studio API for python applications";
+    homepage = "https://github.com/HumanSignal/label-studio-sdk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/HumanSignal/label-studio-sdk/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9485715f3cd..aed6ea9e53d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8271,6 +8271,8 @@ self: super: with self; {
 
   la-panic = callPackage ../development/python-modules/la-panic { };
 
+  label-studio-sdk = callPackage ../development/python-modules/label-studio-sdk { };
+
   labelbox = callPackage ../development/python-modules/labelbox { };
 
   labgrid = callPackage ../development/python-modules/labgrid { };
