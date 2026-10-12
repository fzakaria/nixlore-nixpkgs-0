From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chatgpt: repair cache contents only while no application uses them
Date: Mon, 12 Oct 2026 23:45:39 +0000
Message-ID: <573417.patch.4393d7d23004@nixpkgs.nixlore.dev>
In-Reply-To: <573417@nixpkgs.nixlore.dev>
References: <573417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573417/commits/4393d7d230042dff26d388539f3e797fd1e562f7
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the existing initialization and directory-lock protocol. Refuse repair of an actively used cache, preserve runtime aliases and user additions, and bound app-start waits in the regression tests.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/launcher.nix     | 12 ++++-
 pkgs/by-name/ch/chatgpt/test-launcher.py | 65 ++++++++++++++++++++++--
 2 files changed, 72 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
index fa57876fa246..6091b8634c4d 100644
--- a/pkgs/by-name/ch/chatgpt/launcher.nix
+++ b/pkgs/by-name/ch/chatgpt/launcher.nix
@@ -39,6 +39,7 @@ writeShellApplication {
     done
 
     resourcesAreComplete() {
+      [[ -d "$CHATGPT_RESOURCES_SOURCE/plugins" ]] || return 1
       for resource in codex codex-code-mode-host cua_node native rg tectonic; do
         [[ "$resourcesPath/$resource" -ef "$CHATGPT_RESOURCES_SOURCE/$resource" ]] || return 1
       done
@@ -49,13 +50,18 @@ writeShellApplication {
     }
 
     if [[ ! -f "$resourcesPath/.complete" ]] || ! resourcesAreComplete; then
+      # Repair only with no running app reading or rewriting this resource tree.
+      # Do not wait indefinitely for an application to exit while holding initLock.
+      if ! flock --exclusive --nonblock "$resourcesLockFd"; then
+        echo "ChatGPT bundled-plugin cache needs repair but is in use; close the running app and retry." >&2
+        exit 1
+      fi
       rm -f "$resourcesPath/.complete"
       ln -sfn -t "$resourcesPath" \
         "$CHATGPT_RESOURCES_SOURCE"/{codex,codex-code-mode-host,cua_node,native,rg,tectonic}
       mkdir -p "$resourcesPath/plugins"
       chmod -R u+w "$resourcesPath/plugins"
-      # Restore missing files without overwriting existing mutable manifests,
-      # including when another application instance is using this directory.
+      # Restore missing files without overwriting existing mutable manifests.
       cp -RT --update=none --preserve=mode "$CHATGPT_RESOURCES_SOURCE/plugins" "$resourcesPath/plugins"
       chmod -R u+w "$resourcesPath/plugins"
       # An incompatible existing file type cannot be repaired non-destructively.
@@ -67,6 +73,8 @@ writeShellApplication {
       sync --file-system "$resourcesPath"
       touch "$resourcesPath/.complete"
       sync --file-system "$resourcesPath"
+      # The launched app retains a shared lock so tmpfiles skips its resources.
+      flock --shared "$resourcesLockFd"
     fi
     exec {initLockFd}>&-
 
diff --git a/pkgs/by-name/ch/chatgpt/test-launcher.py b/pkgs/by-name/ch/chatgpt/test-launcher.py
index d7c907487225..7b74e99f6e00 100644
--- a/pkgs/by-name/ch/chatgpt/test-launcher.py
+++ b/pkgs/by-name/ch/chatgpt/test-launcher.py
@@ -2,6 +2,7 @@
 
 import json
 import os
+import selectors
 import subprocess
 import sys
 import tempfile
@@ -127,7 +128,29 @@ if os.environ.get('HOLD_APP'):
                     command.kill()
                 command.wait()
 
-    def test_running_application_holds_cleanup_lock(self):
+    def wait_for_app(self, command):
+        # A failed or deadlocked launcher must not leave this test blocked on read.
+        with selectors.DefaultSelector() as selector:
+            selector.register(command.stdout, selectors.EVENT_READ)
+            self.assertTrue(
+                selector.select(timeout=10), "launcher did not start the app"
+            )
+        self.assertEqual(
+            json.loads(command.stdout.readline())["resources"], str(self.cache)
+        )
+
+    def test_runtime_aliases_and_user_additions_survive_repair(self):
+        self.launch()
+        addition = self.cache / "plugins/local-addition"
+        addition.write_text("keep this file")
+        alias = self.cache / "plugins/latest"
+        alias.symlink_to("browser")
+        (self.cache / "plugins" / self.service).unlink()
+        self.launch()
+        self.assertEqual(addition.read_text(), "keep this file")
+        self.assertEqual(os.readlink(alias), "browser")
+
+    def test_repair_refuses_active_cache_then_succeeds_after_exit(self):
         command = subprocess.Popen(
             [str(LAUNCHER)],
             env={**self.env, "HOLD_APP": "1"},
@@ -137,9 +160,45 @@ if os.environ.get('HOLD_APP'):
             text=True,
         )
         try:
-            self.assertEqual(
-                json.loads(command.stdout.readline())["resources"], str(self.cache)
+            self.wait_for_app(command)
+            missing = self.cache / "plugins" / self.service
+            missing.unlink()
+            manifest = self.cache / "plugins" / self.manifest
+            manifest.write_text('{"modified": true}\n')
+            result = subprocess.run(
+                [str(LAUNCHER)],
+                env=self.env,
+                capture_output=True,
+                text=True,
+                timeout=10,
+                check=False,
             )
+            self.assertNotEqual(result.returncode, 0)
+            self.assertIn("cache needs repair but is in use", result.stderr)
+            self.assertFalse(missing.exists())
+            self.assertTrue((self.cache / ".complete").is_file())
+            self.assertEqual(manifest.read_text(), '{"modified": true}\n')
+            command.communicate(input="x", timeout=10)
+            self.assertEqual(command.returncode, 0)
+            self.launch()
+            self.assertTrue(missing.is_file())
+            self.assertEqual(manifest.read_text(), '{"modified": true}\n')
+        finally:
+            if command.poll() is None:
+                command.kill()
+            command.wait()
+
+    def test_running_application_holds_cleanup_lock(self):
+        command = subprocess.Popen(
+            [str(LAUNCHER)],
+            env={**self.env, "HOLD_APP": "1"},
+            stdin=subprocess.PIPE,
+            stdout=subprocess.PIPE,
+            stderr=subprocess.PIPE,
+            text=True,
+        )
+        try:
+            self.wait_for_app(command)
             result = subprocess.run(
                 ["flock", "--exclusive", "--nonblock", str(self.cache), "true"],
                 timeout=10,
