From: =?utf-8?q?David_L=C3=B3pez?= <hola@devel0pez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-sail: init at 0.2.1
Date: Wed, 05 Aug 2026 15:05:26 +0000
Message-ID: <549560.patch.19fb4ab4dfa8@nixpkgs.nixlore.dev>
In-Reply-To: <549560@nixpkgs.nixlore.dev>
References: <549560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549560/commits/19fb4ab4dfa8c6c879a2063aa4f7f939614adacd
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../python-modules/langchain-sail/default.nix | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-sail/default.nix

diff --git a/pkgs/development/python-modules/langchain-sail/default.nix b/pkgs/development/python-modules/langchain-sail/default.nix
new file mode 100644
index 000000000000..425d663345cd
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-sail/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  langchain-core,
+  langchain-community,
+  langchain-classic,
+
+  # tests
+  pytestCheckHook,
+  pytest-asyncio,
+
+  # passthru
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "langchain-sail";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lakehq";
+    repo = "langchain-sail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-geXv2vzvRyjVyslTam1yIkRsgmyTr5A84BIVsqXODes=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    langchain-core
+    langchain-community
+    langchain-classic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  # The integration tests need pyspark-client (not packaged) and a running Sail
+  # server, so only the unit tests can run in the sandbox.
+  enabledTestPaths = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_sail" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "LangChain integration for Sail, a Spark-compatible compute engine on Apache Arrow and DataFusion";
+    homepage = "https://github.com/lakehq/langchain-sail";
+    changelog = "https://github.com/lakehq/langchain-sail/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.davidlghellin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ace6ceb4be9..dba6bf3f55d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9057,6 +9057,8 @@ self: super: with self; {
 
   langchain-protocol = callPackage ../development/python-modules/langchain-protocol { };
 
+  langchain-sail = callPackage ../development/python-modules/langchain-sail { };
+
   langchain-tests = callPackage ../development/python-modules/langchain-tests { };
 
   langchain-text-splitters = callPackage ../development/python-modules/langchain-text-splitters { };
