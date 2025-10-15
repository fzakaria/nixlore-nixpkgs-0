From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] python3Packages.langchain-openai: disable mis-implemented test
Date: Wed, 15 Oct 2025 18:28:48 +0000
Message-ID: <452333.patch.e42cef9ccaca@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/e42cef9ccaca625a1862f5a430e4ac8247b0c0d1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-openai/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 6004409a4bf0..5bdb38544024 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -92,6 +92,10 @@ buildPythonPackage rec {
     "test_get_token_ids"
     "test_init_o1"
     "test_openai_get_num_tokens"
+
+    # TypeError: exceptions must be derived from Warning, not <class 'NoneType'>
+    # TODO: Remove after 1.0 release
+    "test_init_minimal_reasoning_effort"
   ];
 
   disabledTestPaths = [
