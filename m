From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] python3Packages.llama-index-{agent,program,question-gen}-openai: remove
Date: Mon, 25 Aug 2025 03:06:48 +0000
Message-ID: <436656.patch.0954b52dc7cb@nixpkgs.nixlore.dev>
In-Reply-To: <436656@nixpkgs.nixlore.dev>
References: <436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436656/commits/0954b52dc7cb34f2f41e34cd575edc2cb78ea76a
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages were removed in upstream llama-index due to breaking changes:
- Agent classes including FunctionCallingAgent, ReActAgent, AgentRunner deprecated
- QueryPipeline class and associated code removed
- Agent-based chat engines removed in favor of workflow-based agents

Users should migrate to new workflow agents: FunctionAgent, CodeActAgent,
ReActAgent, and AgentWorkflow.
---
 .../llama-index-agent-openai/default.nix      | 41 -------------------
 .../llama-index-program-openai/default.nix    | 40 ------------------
 .../default.nix                               | 41 -------------------
 .../python-modules/llama-index/default.nix    |  6 ---
 pkgs/top-level/python-packages.nix            | 10 -----
 5 files changed, 138 deletions(-)
 delete mode 100644 pkgs/development/python-modules/llama-index-agent-openai/default.nix
 delete mode 100644 pkgs/development/python-modules/llama-index-program-openai/default.nix
 delete mode 100644 pkgs/development/python-modules/llama-index-question-gen-openai/default.nix

diff --git a/pkgs/development/python-modules/llama-index-agent-openai/default.nix b/pkgs/development/python-modules/llama-index-agent-openai/default.nix
deleted file mode 100644
index a7b7ca7ed607..000000000000
--- a/pkgs/development/python-modules/llama-index-agent-openai/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  hatchling,
-  llama-index-core,
-  llama-index-llms-openai,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "llama-index-agent-openai";
-  version = "0.4.12";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    pname = "llama_index_agent_openai";
-    inherit version;
-    hash = "sha256-0v5T/rac/kV1LttzKL8NJfapBxs8BWeH5mG5Plt0iig=";
-  };
-
-  pythonRelaxDeps = [ "llama-index-llms-openai" ];
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    llama-index-core
-    llama-index-llms-openai
-  ];
-
-  pythonImportsCheck = [ "llama_index.agent.openai" ];
-
-  meta = with lib; {
-    description = "LlamaIndex Agent Integration for OpenAI";
-    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/agent/llama-index-agent-openai";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/llama-index-program-openai/default.nix b/pkgs/development/python-modules/llama-index-program-openai/default.nix
deleted file mode 100644
index 7c1a0b2a59dd..000000000000
--- a/pkgs/development/python-modules/llama-index-program-openai/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  hatchling,
-  llama-index-agent-openai,
-  llama-index-core,
-  llama-index-llms-openai,
-}:
-
-buildPythonPackage rec {
-  pname = "llama-index-program-openai";
-  version = "0.3.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "llama_index_program_openai";
-    inherit version;
-    hash = "sha256-BMlZouYWSJiUvS7uu5lQDW8cF9WIw9oN3HXr0+t0Ue4=";
-  };
-
-  pythonRelaxDeps = [ "llama-index-agent-openai" ];
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    llama-index-agent-openai
-    llama-index-core
-    llama-index-llms-openai
-  ];
-
-  pythonImportsCheck = [ "llama_index.program.openai" ];
-
-  meta = with lib; {
-    description = "LlamaIndex Program Integration for OpenAI";
-    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/program/llama-index-program-openai";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/llama-index-question-gen-openai/default.nix b/pkgs/development/python-modules/llama-index-question-gen-openai/default.nix
deleted file mode 100644
index bea21efd68fa..000000000000
--- a/pkgs/development/python-modules/llama-index-question-gen-openai/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  hatchling,
-  llama-index-core,
-  llama-index-llms-openai,
-  llama-index-program-openai,
-}:
-
-buildPythonPackage rec {
-  pname = "llama-index-question-gen-openai";
-  version = "0.3.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "llama_index_question_gen_openai";
-    inherit version;
-    hash = "sha256-XpMRtDPMJYH/ilMfoZ+zqiGBW6/3WqrN7xF2CslSKqk=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    llama-index-core
-    llama-index-llms-openai
-    llama-index-program-openai
-  ];
-
-  # Tests are only available in the mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "llama_index.question_gen.openai" ];
-
-  meta = with lib; {
-    description = "LlamaIndex Question Gen Integration for Openai Generator";
-    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/question_gen/llama-index-question-gen-openai";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index 8bba3b0d5704..c0c36f235dd0 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -1,7 +1,6 @@
 {
   buildPythonPackage,
   hatchling,
-  llama-index-agent-openai,
   llama-index-cli,
   llama-index-core,
   llama-index-embeddings-openai,
@@ -9,8 +8,6 @@
   llama-index-legacy,
   llama-index-llms-openai,
   llama-index-multi-modal-llms-openai,
-  llama-index-program-openai,
-  llama-index-question-gen-openai,
   llama-index-readers-file,
   llama-index-readers-llama-parse,
 }:
@@ -30,7 +27,6 @@ buildPythonPackage {
   ];
 
   dependencies = [
-    llama-index-agent-openai
     llama-index-cli
     llama-index-core
     llama-index-embeddings-openai
@@ -38,8 +34,6 @@ buildPythonPackage {
     llama-index-legacy
     llama-index-llms-openai
     llama-index-multi-modal-llms-openai
-    llama-index-program-openai
-    llama-index-question-gen-openai
     llama-index-readers-file
     llama-index-readers-llama-parse
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..1933dcc869dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8442,8 +8442,6 @@ self: super: with self; {
 
   llama-index = callPackage ../development/python-modules/llama-index { };
 
-  llama-index-agent-openai = callPackage ../development/python-modules/llama-index-agent-openai { };
-
   llama-index-cli = callPackage ../development/python-modules/llama-index-cli { };
 
   llama-index-core = callPackage ../development/python-modules/llama-index-core { };
@@ -8502,14 +8500,6 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-multi-modal-llms-openai
       { };
 
-  llama-index-program-openai =
-    callPackage ../development/python-modules/llama-index-program-openai
-      { };
-
-  llama-index-question-gen-openai =
-    callPackage ../development/python-modules/llama-index-question-gen-openai
-      { };
-
   llama-index-readers-database =
     callPackage ../development/python-modules/llama-index-readers-database
       { };
