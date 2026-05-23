From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.salmon-mail: fix test_main exit code on click 8.2+
Date: Sat, 23 May 2026 13:58:06 +0000
Message-ID: <523372.patch.ba7dfb678aea@nixpkgs.nixlore.dev>
In-Reply-To: <523372@nixpkgs.nixlore.dev>
References: <523372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523372/commits/ba7dfb678aea2a6e37360d1297f5fd5e2fdc2007
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/salmon-mail/default.nix           |  5 +++++
 .../salmon-mail/test-main-click-8.2-exit-code.patch  | 12 ++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/salmon-mail/test-main-click-8.2-exit-code.patch

diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
index 49e9a3fc2fae..a15e50001bdf 100644
--- a/pkgs/development/python-modules/salmon-mail/default.nix
+++ b/pkgs/development/python-modules/salmon-mail/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-ysBO/ridfy7YPoTsVwAxar9UvfM/qxrx2dp0EtDNLvE=";
   };
 
+  patches = [
+    # Fix test_main expecting exit code 0 from click group with no args (click 8.2 returns 2).
+    ./test-main-click-8.2-exit-code.patch
+  ];
+
   nativeCheckInputs = [
     jinja2
     unittestCheckHook
diff --git a/pkgs/development/python-modules/salmon-mail/test-main-click-8.2-exit-code.patch b/pkgs/development/python-modules/salmon-mail/test-main-click-8.2-exit-code.patch
new file mode 100644
index 000000000000..ec1d4f735c40
--- /dev/null
+++ b/pkgs/development/python-modules/salmon-mail/test-main-click-8.2-exit-code.patch
@@ -0,0 +1,12 @@
+--- a/tests/test_command.py
++++ b/tests/test_command.py
+@@ -48,7 +48,8 @@
+     def test_main(self):
+         runner = CliRunner()
+         result = runner.invoke(commands.main)
+-        self.assertEqual(result.exit_code, 0)
++        # click 8.2 changed the exit code when no_args_is_help displays help: 0 -> 2.
++        self.assertEqual(result.exit_code, 2)
+
+     @patch('salmon.queue.Queue')
+     def test_queue_command(self, MockQueue):
