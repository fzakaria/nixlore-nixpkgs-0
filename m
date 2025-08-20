From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.reflex: disable tests that fail in Darwin sandbox
Date: Wed, 20 Aug 2025 16:40:34 +0000
Message-ID: <435318.patch.1e5a388e9b4e@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/1e5a388e9b4edc1f78fbb45f5970bbc9b2265ada
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reflex/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 4a826e65aa47..70e5c6bc02a2 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -31,6 +31,7 @@
   rich,
   sqlmodel,
   starlette-admin,
+  stdenv,
   typer,
   typing-extensions,
   unzip,
@@ -124,8 +125,14 @@ buildPythonPackage rec {
     # tries to run bun or npm
     "test_output_system_info"
     # Comparison with magic string
-    # TODO Recheck on next update as it appears to be fixed in 8.0.x
     "test_background_task_no_block"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 1] Operation not permitted (fails in sandbox)
+    "test_is_process_on_port_free_port"
+    "test_is_process_on_port_occupied_port"
+    "test_is_process_on_port_both_protocols"
+    "test_is_process_on_port_concurrent_access"
   ];
 
   disabledTestPaths = [
