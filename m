From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-mistralai: disable test that requires network access
Date: Fri, 06 Mar 2026 05:33:28 +0000
Message-ID: <497101.patch.4b1d49bf6a1e@nixpkgs.nixlore.dev>
In-Reply-To: <497101@nixpkgs.nixlore.dev>
References: <497101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497101/commits/4b1d49bf6a1e16ae19f528e739a5625bd6c32dca
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-mistralai/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index d387144d2a53..b3e10c40b27d 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -59,6 +59,9 @@ buildPythonPackage rec {
     "test__convert_dict_to_message_tool_call"
     # Fails when langchain-core gets ahead of this package
     "test_serdes"
+    # RuntimeError: Cannot send a request, as the client has been closed.
+    # Tries to download from huggingface hub
+    "test_mistral_init"
   ];
 
   pythonImportsCheck = [ "langchain_mistralai" ];
