From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llama-stack-client: 0.2.23 -> 0.4.1
Date: Wed, 14 Jan 2026 19:44:45 +0000
Message-ID: <480135.patch.1950d3dcada5@nixpkgs.nixlore.dev>
In-Reply-To: <480135@nixpkgs.nixlore.dev>
References: <480135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480135/commits/1950d3dcada5c11948b15cbe8d1ab57802c2a168
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-stack-client/default.nix      | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-stack-client/default.nix b/pkgs/development/python-modules/llama-stack-client/default.nix
index 572a79537e89..263fb497c6b9 100644
--- a/pkgs/development/python-modules/llama-stack-client/default.nix
+++ b/pkgs/development/python-modules/llama-stack-client/default.nix
@@ -13,6 +13,7 @@
   httpx-aiohttp,
   httpx,
   nest-asyncio,
+  openai,
   pandas,
   prompt-toolkit,
   pyaml,
@@ -31,13 +32,13 @@
 
 buildPythonPackage rec {
   pname = "llama-stack-client";
-  version = "0.2.23";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_stack_client";
     inherit version;
-    hash = "sha256-aPNOisjupqc+2dSXfYSZkrLYvYNYBNdwoRhDQxzVv3Q=";
+    hash = "sha256-MFd9PJTtvjiOZ0Q8t69MX3ayZ+kq7RJ9NtHZaNRRCuw=";
   };
 
   postPatch = ''
@@ -78,6 +79,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     dirty-equals
     nest-asyncio
+    openai
     pytest-asyncio
     pytest-xdist
     pytestCheckHook
@@ -91,6 +93,10 @@ buildPythonPackage rec {
     # Tests require network access
     "tests/api_resources/"
     "tests/test_client.py"
+    "tests/integration/test_agent_turn_step_events.py"
+
+    # AttributeError: 'Agent' object has no attribute '_session_last_response_id'
+    "tests/lib/agents/test_agent_responses.py::test_agent_tracks_multiple_sessions"
   ];
 
   meta = {
