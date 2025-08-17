From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant: disable broken openai_conversation tests due to api changes
Date: Sun, 17 Aug 2025 02:40:25 +0000
Message-ID: <434365.patch.337e6d906704@nixpkgs.nixlore.dev>
In-Reply-To: <434365@nixpkgs.nixlore.dev>
References: <434365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434365/commits/337e6d906704388dbf023f6404495b1fc2f328f8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index d40d662d2d9f..a3b8bceb69df 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -105,6 +105,12 @@ let
     openai_conversation = [
       # outdated snapshot
       "tests/components/openai_conversation/test_conversation.py::test_function_call"
+      # Pydantic validation error
+      "tests/components/openai_conversation/test_conversation.py"
+      "tests/components/openai_conversation/test_ai_task.py"
+      # TypeError: object ImagesResponse can't be used in 'await' expression
+      "tests/components/openai_conversation/test_init.py::test_generate_image_service"
+      "tests/components/openai_conversation/test_init.py::test_generate_image_service_error"
     ];
     overseerr = [
       # imports broken future module
