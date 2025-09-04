From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python313Packages.langchain-qdrant: init at 0.2.0
Date: Thu, 04 Sep 2025 11:11:36 +0000
Message-ID: <440120.patch.21ddee554815@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/21ddee55481536021befcd7cf0566179600b13c3
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-qdrant/default.nix              | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-qdrant/default.nix

diff --git a/pkgs/development/python-modules/langchain-qdrant/default.nix b/pkgs/development/python-modules/langchain-qdrant/default.nix
new file mode 100644
index 000000000000..c64bf4c9061d
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-qdrant/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  langchain-core,
+  pytest,
+  freezegun,
+  pytest-mock,
+  syrupy,
+  pytest-watch,
+  pytest-asyncio,
+  requests,
+  pytest-socket,
+  gitUpdater,
+  qdrant-client,
+  pydantic,
+}:
+buildPythonPackage rec {
+  pname = "langchain-qdrant";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain";
+    tag = "langchain-qdrant==${version}";
+    hash = "sha256-Y8KWaQ8c2agVHGnjRs/T2yBDm0zbFV48K2h/aJ9CDEA=";
+  };
+
+  sourceRoot = "${src.name}/libs/partners/qdrant";
+
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [
+    # Each component release requests the exact latest core.
+    # That prevents us from updating individual components.
+    "langchain-core"
+  ];
+
+  dependencies = [
+    qdrant-client
+    pydantic
+    langchain-core
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    freezegun
+    pytest-mock
+    syrupy
+    pytest-watch
+    pytest-asyncio
+    requests
+    pytest-socket
+    langchain-core
+  ];
+
+  enabledTestPaths = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_qdrant" ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "langchain-qdrant==";
+  };
+
+  meta = {
+    changelog = "https://github.com/langchain-ai/langchain/releases/tag/${src.tag}";
+    description = "Integration package connecting Qdrant related classes and LangChain";
+    downloadPage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/qdrant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gurjaka
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69132ca0b172..d97904ada749 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7944,6 +7944,8 @@ self: super: with self; {
 
   langchain-perplexity = callPackage ../development/python-modules/langchain-perplexity { };
 
+  langchain-qdrant = callPackage ../development/python-modules/langchain-qdrant { };
+
   langchain-tests = callPackage ../development/python-modules/langchain-tests { };
 
   langchain-text-splitters = callPackage ../development/python-modules/langchain-text-splitters { };
