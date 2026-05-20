From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-google-genai: disable test that fails with google-genai >= 1.74
Date: Wed, 20 May 2026 18:03:46 +0000
Message-ID: <522320.patch.9e485ffaf878@nixpkgs.nixlore.dev>
In-Reply-To: <522320@nixpkgs.nixlore.dev>
References: <522320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522320/commits/9e485ffaf878ffca1cae74d5bd83f723004ee991
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-google-genai/default.nix          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index af7e50122f3a..400856c41f9e 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -72,7 +72,8 @@ buildPythonPackage (finalAttrs: {
 
   disabledTestPaths = [
     # AssertionError: assert {'google_maps...s': None, ...} == {'google_maps...a'...
-    "tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response0-expected_grounding_metadata0]"
+    # https://github.com/langchain-ai/langchain-google/issues/1791
+    "tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata"
   ];
 
   pythonImportsCheck = [ "langchain_google_genai" ];
