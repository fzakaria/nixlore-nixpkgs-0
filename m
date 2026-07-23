From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pinecone: rename from pinecone-client
Date: Thu, 23 Jul 2026 03:06:49 +0000
Message-ID: <544752.patch.6ffbccf57ae6@nixpkgs.nixlore.dev>
In-Reply-To: <544752@nixpkgs.nixlore.dev>
References: <544752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544752/commits/6ffbccf57ae6d3465abc9f434cd38087c5b2e128
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the attribute and directory to pname. Keep pinecone-client as a
deprecated alias.
---
 pkgs/by-name/op/open-webui/package.nix        |  2 +-
 .../python-modules/haystack-ai/default.nix    |  4 +-
 .../pinecone-client/default.nix               | 48 -------------------
 .../python-modules/pinecone/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 53 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pinecone-client/default.nix
 create mode 100644 pkgs/development/python-modules/pinecone/default.nix

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 2a402879ce3f..258878ce0b3e 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -214,7 +214,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       gcp-storage-emulator
       moto
       oracledb
-      pinecone-client
+      pinecone
       playwright
       pymilvus
       pymongo
diff --git a/pkgs/development/python-modules/haystack-ai/default.nix b/pkgs/development/python-modules/haystack-ai/default.nix
index fd9700dd0579..1b4509671c42 100644
--- a/pkgs/development/python-modules/haystack-ai/default.nix
+++ b/pkgs/development/python-modules/haystack-ai/default.nix
@@ -71,7 +71,7 @@
   pytesseract,
   faiss-cpu,
   # , faiss-gpu
-  pinecone-client,
+  pinecone,
   onnxruntime,
   onnxruntime-tools,
   # , onnxruntime-gpu
@@ -209,7 +209,7 @@ buildPythonPackage rec {
     # only-faiss-gpu = [
     #   faiss-gpu
     # ];
-    only-pinecone = [ pinecone-client ];
+    only-pinecone = [ pinecone ];
     onnx = [
       onnxruntime
       onnxruntime-tools
diff --git a/pkgs/development/python-modules/pinecone-client/default.nix b/pkgs/development/python-modules/pinecone-client/default.nix
deleted file mode 100644
index 871903f66127..000000000000
--- a/pkgs/development/python-modules/pinecone-client/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  certifi,
-  fetchFromGitHub,
-  hatchling,
-  orjson,
-  pinecone-plugin-assistant,
-  pinecone-plugin-interface,
-  python-dateutil,
-  typing-extensions,
-  urllib3,
-}:
-
-buildPythonPackage rec {
-  pname = "pinecone";
-  version = "8.1.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pinecone-io";
-    repo = "pinecone-python-client";
-    tag = "v${version}";
-    hash = "sha256-VfoSW17Bx/eFlnSxUiQZsfY/y210/sKIF5df/kb2kTc=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    certifi
-    orjson
-    pinecone-plugin-assistant
-    pinecone-plugin-interface
-    python-dateutil
-    typing-extensions
-    urllib3
-  ];
-
-  pythonImportsCheck = [ "pinecone" ];
-
-  meta = {
-    description = "Pinecone python client";
-    homepage = "https://www.pinecone.io/";
-    changelog = "https://github.com/pinecone-io/pinecone-python-client/releases/tag/${src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ happysalada ];
-  };
-}
diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
new file mode 100644
index 000000000000..871903f66127
--- /dev/null
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  fetchFromGitHub,
+  hatchling,
+  orjson,
+  pinecone-plugin-assistant,
+  pinecone-plugin-interface,
+  python-dateutil,
+  typing-extensions,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "pinecone";
+  version = "8.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pinecone-io";
+    repo = "pinecone-python-client";
+    tag = "v${version}";
+    hash = "sha256-VfoSW17Bx/eFlnSxUiQZsfY/y210/sKIF5df/kb2kTc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    certifi
+    orjson
+    pinecone-plugin-assistant
+    pinecone-plugin-interface
+    python-dateutil
+    typing-extensions
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "pinecone" ];
+
+  meta = {
+    description = "Pinecone python client";
+    homepage = "https://www.pinecone.io/";
+    changelog = "https://github.com/pinecone-io/pinecone-python-client/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0f137fc7e207..26fba2adfa2c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -437,6 +437,7 @@ mapAliases {
   percol = throw "percol has been removed because it hasn't been updated since 2019"; # added 2025-05-25
   pilight = throw "'pilight' has been removed, because it is unmaintained since 2019 and the integration was removed from Home Assistant."; # added 2026-05-06
   pillow-avif-plugin = throw "'pillow-avif-plugin' has been removed because 'pillow' has native avif support since 11.3"; # added 2025-11-26
+  pinecone-client = warnAlias "'pinecone-client' has been renamed to 'pinecone'" pinecone; # added 2026-07-22
   pizzapi = throw "pizzapi was removed because it no longer works"; # added 2025-12-03
   pkuseg = throw "'pkuseg' has been removed because it was not supported on newer versions of Python"; # added 2026-01-20
   ploomber-extension = throw "'ploomber-extension' has been removed since the upstream repo was archived"; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59611c41a313..ae521dc418d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13189,7 +13189,7 @@ self: super: with self; {
 
   pinboard = callPackage ../development/python-modules/pinboard { };
 
-  pinecone-client = callPackage ../development/python-modules/pinecone-client { };
+  pinecone = callPackage ../development/python-modules/pinecone { };
 
   pinecone-plugin-assistant = callPackage ../development/python-modules/pinecone-plugin-assistant { };
 
