From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai: fix tests
Date: Tue, 24 Feb 2026 21:31:02 +0000
Message-ID: <493799.patch.9f059ecbff58@nixpkgs.nixlore.dev>
In-Reply-To: <493799@nixpkgs.nixlore.dev>
References: <493799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493799/commits/9f059ecbff5842a1df6f97997de2e304f0888ba2
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add a2a-sdk and aiocache to nativeCheckInputs to enable a2a unit tests
- Disable tests requiring:
  - network access (a2a integration, tool call streaming)
  - missing native providers (anthropic, azure, gemini)
  - API keys for event emission test

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/python-modules/crewai/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 1f49c26e1926..123e5e496d03 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -35,6 +35,8 @@
   uv,
 
   # tests
+  a2a-sdk,
+  aiocache,
   pytestCheckHook,
   pytest-asyncio,
   pytest-xdist,
@@ -137,6 +139,12 @@ buildPythonPackage rec {
     "tests/llms/hooks/test_anthropic_interceptor.py"
     "tests/llms/hooks/test_unsupported_providers.py"
 
+    # a2a integration test requires network (A2A_TEST_ENDPOINT)
+    "tests/a2a/test_a2a_integration.py"
+
+    # Tests requiring missing optional providers + network
+    "tests/llms/test_tool_call_streaming.py"
+
     # Tests requiring network/API access
     "tests/llms/openai"
     "tests/telemetry"
@@ -381,6 +389,7 @@ buildPythonPackage rec {
     "test_multiple_handlers_for_same_event"
     "test_llm_emits_event_with_lite_agent"
     "test_tools_emits_finished_events"
+    "test_agent_emits_execution_error_event"
     "test_agent_emits_execution_started_and_completed_events"
     "test_crew_emits_end_kickoff_event"
     "test_llm_emits_stream_chunk_events"
@@ -433,6 +442,8 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    a2a-sdk
+    aiocache
     pytestCheckHook
     pytest-asyncio
     pytest-xdist
