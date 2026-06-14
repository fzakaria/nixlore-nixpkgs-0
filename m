From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: disable tests that fail on Darwin
Date: Sun, 14 Jun 2026 20:50:32 +0000
Message-ID: <531785.patch.0e9f1ddd1bd8@nixpkgs.nixlore.dev>
In-Reply-To: <531785@nixpkgs.nixlore.dev>
References: <531785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531785/commits/0e9f1ddd1bd80990ffff4cb37c7d35d1db0e14c1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/a2a-sdk/default.nix          | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index 347dbb2c2317..7a66bc4e917c 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -27,6 +27,7 @@
   sqlalchemy,
   sse-starlette,
   starlette,
+  stdenv,
   uv-dynamic-versioning,
   uvicorn,
 }:
@@ -104,10 +105,18 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "a2a" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
-    # _pickle.PicklingError: Can't pickle local object <function...
-    "test_notification_triggering"
-  ];
+  disabledTests =
+    [ ]
+    ++ lib.optionals (pythonAtLeast "3.14") [
+      # _pickle.PicklingError: Can't pickle local object <function...
+      "test_notification_triggering"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # AttributeError: Can't get local object 'FastAPI.setup.<locals>.openap…
+      "test_notification_triggering_with_in_message_config_e2e"
+      "test_notification_triggering_after_config_change_e2e"
+      "test_trace_function_sync_attribute_extractor_error_logged"
+    ];
 
   meta = {
     description = "Python SDK for the Agent2Agent (A2A) Protocol";
