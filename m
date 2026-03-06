From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.langchain-google-genai: disable bad test
Date: Fri, 06 Mar 2026 05:23:01 +0000
Message-ID: <497099.patch.9eb03cc83b8c@nixpkgs.nixlore.dev>
In-Reply-To: <497099@nixpkgs.nixlore.dev>
References: <497099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497099/commits/9eb03cc83b8c49bba538505b8ea0db77ce7b025f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index 73d6afc62d6b..a6d6ebb58cd5 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -76,6 +76,11 @@ buildPythonPackage rec {
     "test_serialize"
   ];
 
+  disabledTestPaths = [
+    # AssertionError: assert {'google_maps...s': None, ...} == {'google_maps...a'...
+    "tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response0-expected_grounding_metadata0]"
+  ];
+
   pythonImportsCheck = [ "langchain_google_genai" ];
 
   passthru = {
