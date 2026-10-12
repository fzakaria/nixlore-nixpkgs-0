From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chatgpt: declare cache validation helpers and test a sparse PATH
Date: Mon, 12 Oct 2026 23:45:40 +0000
Message-ID: <573417.patch.027358b07665@nixpkgs.nixlore.dev>
In-Reply-To: <573417@nixpkgs.nixlore.dev>
References: <573417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573417/commits/027358b07665c1f1b28353963a07175c9666432f
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cache presence check uses GNU find. Declare findutils in the launcher runtime and run regression fixtures without host PATH helpers to prevent undeclared dependencies from being hidden.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/launcher.nix     | 2 ++
 pkgs/by-name/ch/chatgpt/test-launcher.py | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
index 6091b8634c4d..bea896e50329 100644
--- a/pkgs/by-name/ch/chatgpt/launcher.nix
+++ b/pkgs/by-name/ch/chatgpt/launcher.nix
@@ -1,6 +1,7 @@
 # Electron rewrites bundled plugin manifests, so they need a writable copy.
 {
   coreutils,
+  findutils,
   flock,
   writeShellApplication,
 }:
@@ -10,6 +11,7 @@ writeShellApplication {
 
   runtimeInputs = [
     coreutils
+    findutils
     flock
   ];
 
diff --git a/pkgs/by-name/ch/chatgpt/test-launcher.py b/pkgs/by-name/ch/chatgpt/test-launcher.py
index 7b74e99f6e00..1b7bca8699fe 100644
--- a/pkgs/by-name/ch/chatgpt/test-launcher.py
+++ b/pkgs/by-name/ch/chatgpt/test-launcher.py
@@ -19,6 +19,8 @@ class LauncherTests(unittest.TestCase):
         self.root = Path(self.temporary.name)
         self.source = self.root / "resources"
         self.source.mkdir()
+        empty_path = self.root / "empty-path"
+        empty_path.mkdir()
         for resource in ["codex", "codex-code-mode-host", "rg"]:
             (self.source / resource).write_text("fixture")
         for resource in ["cua_node", "native", "tectonic"]:
@@ -46,6 +48,7 @@ if os.environ.get('HOLD_APP'):
         app.chmod(0o755)
         self.env = {
             **os.environ,
+            "PATH": str(empty_path),
             "HOME": str(self.root / "home"),
             "XDG_CACHE_HOME": str(self.root / "cache"),
             "CHATGPT_EXECUTABLE": str(app),
