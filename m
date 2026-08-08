From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dashscope: 1.25.9 -> 1.26.6
Date: Sat, 08 Aug 2026 03:45:56 +0000
Message-ID: <550380.patch.012818e23cc8@nixpkgs.nixlore.dev>
In-Reply-To: <550380@nixpkgs.nixlore.dev>
References: <550380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550380/commits/012818e23cc87c9460da1d112fec8a98d53f2069
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dashscope/default.nix      | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dashscope/default.nix b/pkgs/development/python-modules/dashscope/default.nix
index 685106b24dd3..013d53902bf7 100644
--- a/pkgs/development/python-modules/dashscope/default.nix
+++ b/pkgs/development/python-modules/dashscope/default.nix
@@ -11,21 +11,32 @@
   websocket-client,
   cryptography,
   certifi,
+  typer,
+  rich,
+  httpx,
+  httpx-sse,
+  pyyaml,
+  # Optional dependencies
+  tiktoken,
   # Test
   pytestCheckHook,
-  tiktoken,
+  pytest-asyncio,
+  pydantic,
+  tenacity,
 }:
 
 buildPythonPackage rec {
   pname = "dashscope";
-  version = "1.25.9";
+  version = "1.26.6";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "dashscope";
     repo = "dashscope-sdk-python";
     tag = "v${version}";
-    hash = "sha256-VR7Auso+0al9qAE3IDFAPl5zIX0Yp9OfJchR+Q9DB1o=";
+    hash = "sha256-4plniNvpRNIUquTRDJZonQsa4inktGS7AluxKsX+Mpg=";
   };
 
   build-system = [ setuptools ];
@@ -36,8 +47,18 @@ buildPythonPackage rec {
     websocket-client
     cryptography
     certifi
+    typer
+    rich
+    httpx
+    httpx-sse
+    # Not listed in requirements.txt
+    pyyaml
   ];
 
+  optional-dependencies = {
+    tokenizer = [ tiktoken ];
+  };
+
   # Specify the version explicitly
   postPatch = ''
     substituteInPlace setup.py \
@@ -46,8 +67,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    tiktoken
-  ];
+    pytest-asyncio
+    pydantic
+    tenacity
+  ]
+  ++ optional-dependencies.tokenizer;
 
   pythonImportsCheck = [ "dashscope" ];
 
@@ -55,6 +79,9 @@ buildPythonPackage rec {
     # Needs network access and/or API key
     "TestAsyncImageSynthesisRequest"
     "TestAsyncRequest"
+    "TestAsyncSessionLifecycle"
+    "TestAsyncSessionUsage"
+    "TestAsyncSessionWithDifferentMethods"
     "TestAsyncVideoSynthesisRequest"
     "TestEncryption"
     "TestSpeechRecognition"
