From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.langgraph-store-mongodb: init at 1.0.1
Date: Wed, 12 Nov 2025 19:23:33 +0000
Message-ID: <461021.patch.1364042d4886@nixpkgs.nixlore.dev>
In-Reply-To: <461021@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021/commits/1364042d488611343e70b84d345419ee1743e728
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langgraph-store-mongodb/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/langgraph-store-mongodb/default.nix

diff --git a/pkgs/development/python-modules/langgraph-store-mongodb/default.nix b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
new file mode 100644
index 000000000000..1ec43c58a853
--- /dev/null
+++ b/pkgs/development/python-modules/langgraph-store-mongodb/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  langgraph-checkpoint,
+  langchain-mongodb,
+}:
+
+buildPythonPackage rec {
+  pname = "langgraph-store-mongodb";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-mongodb";
+    tag = "libs/langgraph-store-mongodb/v${version}";
+    hash = "sha256-/dafQK6iy85rMt7FMVb3ssaIop9JjjrwajaHAfBUp7g=";
+  };
+
+  sourceRoot = "${src.name}/libs/langgraph-store-mongodb";
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    langgraph-checkpoint
+    langchain-mongodb
+  ];
+
+  # Connection Refused (to mongodb://localhost:27017)
+  # Note that `langchain-mongodb` runs the same tests with mocks.
+  doCheck = false;
+
+  pythonImportsCheck = [ "langgraph.store.mongodb" ];
+
+  meta = {
+    description = "Integrations between MongoDB, Atlas, LangChain, and LangGraph";
+    homepage = "https://github.com/langchain-ai/langchain-mongodb/tree/main/libs/langgraph-store-mongodb";
+    changelog = "https://github.com/langchain-ai/langchain-mongodb/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca504685a4fd..ea29928de797 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8139,6 +8139,8 @@ self: super: with self; {
 
   langgraph-sdk = callPackage ../development/python-modules/langgraph-sdk { };
 
+  langgraph-store-mongodb = callPackage ../development/python-modules/langgraph-store-mongodb { };
+
   langid = callPackage ../development/python-modules/langid { };
 
   langsmith = callPackage ../development/python-modules/langsmith { };
