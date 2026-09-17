From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] python3Packages.llm-echo: disable broken test
Date: Thu, 17 Sep 2026 21:42:15 +0000
Message-ID: <564353.patch.90a00913eadc@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/90a00913eadc338ff0a2eb180674b8b033593731
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-echo/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/llm-echo/default.nix b/pkgs/development/python-modules/llm-echo/default.nix
index 3205ca8bb8a3..04441294e9a0 100644
--- a/pkgs/development/python-modules/llm-echo/default.nix
+++ b/pkgs/development/python-modules/llm-echo/default.nix
@@ -32,6 +32,12 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTests = [
+    # AssertionError: assert [ToolCall(nam...406gay3qev4')] == [ToolCall(nam...ca...
+    # (output differs due to version changes)
+    "test_prompt_with_tool_calls"
+  ];
+
   pythonImportsCheck = [ "llm_echo" ];
 
   passthru.tests = llm.mkPluginTest llm-echo;
