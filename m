From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python313Packages.flag-embedding: init at 1.3.5
Date: Thu, 04 Sep 2025 11:11:35 +0000
Message-ID: <440120.patch.aaba2cd45e39@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/aaba2cd45e39f8b24d5db5f31fc2aa5b8a01ae2a
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flag-embedding/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/flag-embedding/default.nix

diff --git a/pkgs/development/python-modules/flag-embedding/default.nix b/pkgs/development/python-modules/flag-embedding/default.nix
new file mode 100644
index 000000000000..b94a0570eb20
--- /dev/null
+++ b/pkgs/development/python-modules/flag-embedding/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  # Build system
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  # Dependencies
+  transformers,
+  datasets,
+  accelerate,
+  sentence-transformers,
+  peft,
+  sentencepiece,
+  protobuf,
+  ir-datasets,
+}:
+buildPythonPackage rec {
+  pname = "flag-embedding";
+  version = "1.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FlagOpen";
+    repo = "FlagEmbedding";
+    tag = "v${version}";
+    hash = "sha256-8W0tezt0MUIyQgeq8r10biGiR8ePmDgiJCBD7oudHuQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    transformers
+    datasets
+    accelerate
+    sentence-transformers
+    peft
+    sentencepiece
+    protobuf
+    ir-datasets
+  ];
+
+  pythonImportsCheck = [
+    "FlagEmbedding"
+  ];
+
+  meta = {
+    description = "Retrieval and Retrieval-augmented LLMs";
+    homepage = "http://www.bge-model.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gurjaka ];
+    mainProgram = "flag-embedding";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a37a74ea9af..69132ca0b172 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5221,6 +5221,8 @@ self: super: with self; {
 
   fjaraskupan = callPackage ../development/python-modules/fjaraskupan { };
 
+  flag-embedding = callPackage ../development/python-modules/flag-embedding { };
+
   flake8 = callPackage ../development/python-modules/flake8 { };
 
   flake8-blind-except = callPackage ../development/python-modules/flake8-blind-except { };
