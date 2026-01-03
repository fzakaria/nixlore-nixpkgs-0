From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-component-tests.google_generative_ai_conversation: fix with google-genai 1.54.0
Date: Sat, 03 Jan 2026 15:19:09 +0000
Message-ID: <476624.patch.c76c73de3ce2@nixpkgs.nixlore.dev>
In-Reply-To: <476624@nixpkgs.nixlore.dev>
References: <476624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476624/commits/c76c73de3ce2edb894bb1fb5c0e25399bc1f7c86
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed with:
```
FAILED tests/components/google_generative_ai_conversation/test_conversation.py::test_function_call - AssertionError: assert {'media_resolution': None, 'code_execution_result': None, 'executable_code': None, 'file_data': None, 'function_call': None, 'function_response': {'will_continue': None, 'scheduling': None, 'parts': None, 'id': None, 'name': 'test_tool', 'response': {'result': 'Test response'}}, 'inline_data': None, 'text': None, 'thought': None, 'thought_signature': None, 'video_metadata': None} == {'code_execution_result': None, 'executable_code': None, 'file_data': None, 'function_call': None, 'function_response': {'id': None, 'name': 'test_tool', 'response': {'result': 'Test response'}, 'scheduling': None, 'will_continue': None}, 'inline_data': None, 'text': None, 'thought': None, 'thought_signature': None, 'video_metadata': None}
homeassistant-test-google_generative_ai_conversation>
  Common items:
  {'code_execution_result': None,
   'executable_code': None,
   'file_data': None,
   'function_call': None,
   'inline_data': None,
   'text': None,
   'thought': None,
   'thought_signature': None,
   'video_metadata': None}
  Differing items:
  {'function_response': {'id': None, 'name': 'test_tool', 'parts': None, 'response': {'result': 'Test response'}, ...}} != {'function_response': {'id': None, 'name': 'test_tool', 'response': {'result': 'Test response'}, 'scheduling': None, ...}}
  Left contains 1 more item:
  {'media_resolution': None}
homeassistant-test-google_generative_ai_conversation>
  Full diff:
    {
        'code_execution_result': None,
        'executable_code': None,
        'file_data': None,
        'function_call': None,
        'function_response': {
            'id': None,
            'name': 'test_tool',
  +         'parts': None,
            'response': {
                'result': 'Test response',
            },
            'scheduling': None,
            'will_continue': None,
        },
        'inline_data': None,
  +     'media_resolution': None,
        'text': None,
        'thought': None,
        'thought_signature': None,
        'video_metadata': None,
    }
```
---
 pkgs/servers/home-assistant/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 18d106265f79..ece3b9574ebe 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -158,6 +158,10 @@ let
   };
 
   extraDisabledTestPaths = {
+    google_generative_ai_conversation = [
+      # Fails because googleapis/python-genai added 2 fields to a dict
+      "tests/components/google_generative_ai_conversation/test_conversation.py::test_function_call"
+    ];
     jellyfin = [
       # AssertionError: assert 'audio/x-flac' == 'audio/flac'
       "tests/components/jellyfin/test_media_source.py::test_resolve"
