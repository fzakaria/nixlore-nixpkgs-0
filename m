From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pinecone-plugin-inference: remove due to deprecation
Date: Wed, 27 Aug 2025 12:33:45 +0000
Message-ID: <437499.patch.c48d39166f8a@nixpkgs.nixlore.dev>
In-Reply-To: <437499@nixpkgs.nixlore.dev>
References: <437499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437499/commits/c48d39166f8a04abec6bf95df83f9b34fd8cb872
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pinecone-client/default.nix               |  4 +-
 .../pinecone-plugin-assistant/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/pinecone-plugin-assistant/default.nix

diff --git a/pkgs/development/python-modules/pinecone-client/default.nix b/pkgs/development/python-modules/pinecone-client/default.nix
index a1aee13ecc50..e8a6bff05bbe 100644
--- a/pkgs/development/python-modules/pinecone-client/default.nix
+++ b/pkgs/development/python-modules/pinecone-client/default.nix
@@ -13,8 +13,8 @@
   setuptools,
   tqdm,
   typing-extensions,
+  pinecone-plugin-assistant,
   pinecone-plugin-interface,
-  pinecone-plugin-inference,
   urllib3,
 }:
 
@@ -42,8 +42,8 @@ buildPythonPackage rec {
     loguru
     numpy
     python-dateutil
+    pinecone-plugin-assistant
     pinecone-plugin-interface
-    pinecone-plugin-inference
     pyyaml
     requests
     tqdm
diff --git a/pkgs/development/python-modules/pinecone-plugin-assistant/default.nix b/pkgs/development/python-modules/pinecone-plugin-assistant/default.nix
new file mode 100644
index 000000000000..ed8bdb5847a4
--- /dev/null
+++ b/pkgs/development/python-modules/pinecone-plugin-assistant/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchPypi,
+  poetry-core,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pinecone-plugin-assistant";
+  version = "1.7.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pinecone_plugin_assistant";
+    inherit version;
+    hash = "sha256-4m47oQqLccPaDXd8/0B2aAIugpY8SRPQ/+tsVSch5II=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonRelaxDeps = [
+    "packaging"
+  ];
+
+  meta = {
+    homepage = "https://www.pinecone.io/";
+    maintainers = with lib.maintainers; [ codgician ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    description = "Assistant plugin for Pinecone SDK";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a96dff3fb2c4..9351c9e473ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11662,6 +11662,8 @@ self: super: with self; {
 
   pinecone-client = callPackage ../development/python-modules/pinecone-client { };
 
+  pinecone-plugin-assistant = callPackage ../development/python-modules/pinecone-plugin-assistant { };
+
   pinecone-plugin-inference = callPackage ../development/python-modules/pinecone-plugin-inference { };
 
   pinecone-plugin-interface = callPackage ../development/python-modules/pinecone-plugin-interface { };
