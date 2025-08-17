From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] home-assistant: disable broken nbzget test due to parameterized type change
Date: Sun, 17 Aug 2025 02:40:24 +0000
Message-ID: <434365.patch.42370b01e0d7@nixpkgs.nixlore.dev>
In-Reply-To: <434365@nixpkgs.nixlore.dev>
References: <434365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434365/commits/42370b01e0d7b0e902410673ba1c05070d1276ea
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index aa7a75b9df04..d40d662d2d9f 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -95,6 +95,13 @@ let
       # aioserial mock produces wrong state
       "tests/components/modem_callerid/test_init.py::test_setup_entry"
     ];
+    nzbget = [
+      # type assertion fails due to introduction of parameterized type
+      "tests/components/nzbget/test_config_flow.py::test_user_form"
+      "tests/components/nzbget/test_config_flow.py::test_user_form_show_advanced_options"
+      "tests/components/nzbget/test_config_flow.py::test_user_form_cannot_connect"
+      "tests/components/nzbget/test_init.py::test_async_setup_raises_entry_not_ready"
+    ];
     openai_conversation = [
       # outdated snapshot
       "tests/components/openai_conversation/test_conversation.py::test_function_call"
