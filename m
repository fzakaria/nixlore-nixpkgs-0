From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: fix build
Date: Thu, 02 Apr 2026 21:56:02 +0000
Message-ID: <506140.patch.6265c7b2e25e@nixpkgs.nixlore.dev>
In-Reply-To: <506140@nixpkgs.nixlore.dev>
References: <506140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506140/commits/6265c7b2e25e2bccbde6d08908f8b5694aa33ef1
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable tests that require network access
---
 pkgs/by-name/ai/aider-chat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 2d314a108d31..0dd4adcbe110 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -185,6 +185,11 @@ let
       # Tests require network
       "test_urls"
       "test_get_commit_message_with_custom_prompt"
+
+      # Tests require network access to fetch model information from GitHub
+      "test_cmd_read_only_with_image_file"
+      "test_cmd_tokens_output"
+      "test_max_context_tokens"
       # FileNotFoundError
       "test_get_commit_message"
       # Expected 'launch_gui' to have been called once
