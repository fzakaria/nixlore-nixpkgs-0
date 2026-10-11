From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtmux: disable tests incompatible with tmux 3.8
Date: Sun, 11 Oct 2026 23:05:57 +0000
Message-ID: <573003.patch.7829c975f230@nixpkgs.nixlore.dev>
In-Reply-To: <573003@nixpkgs.nixlore.dev>
References: <573003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573003/commits/7829c975f230a69b84a12f69ce32e37269789bb3
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps libtmux building for downstream consumers (e.g. tmuxp). In
practice, I did not notice any regressions with applications like tmuxp
on the upgraded tmux 3.8.
---
 .../python-modules/libtmux/default.nix        | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
index f870f7ae1d77..3417d2bd8161 100644
--- a/pkgs/development/python-modules/libtmux/default.nix
+++ b/pkgs/development/python-modules/libtmux/default.nix
@@ -45,20 +45,28 @@ buildPythonPackage (finalAttrs: {
   enabledTestPaths = [ "tests" ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test/test_retry.py" ];
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # basename for sleep is coreutils, not sleep
-    "test_break_pane_no_name_uses_natural_name"
-    # Fail with: 'no server running on /tmp/tmux-1000/libtmux_test8sorutj1'.
-    "test_new_session_width_height"
-    # AssertionError: assert '' == '$'
-    "test_capture_pane"
-    # AssertionError: assert '' == '$'
-    "test_capture_pane_start"
-    # AssertionError: assert '' == '$'
-    "test_capture_pane_end"
-    # IndexError: list index out of range
-    "test_new_window_with_environment"
-  ];
+  disabledTests =
+    # Incompatible with tmux 3.8 (can likely remove if/when https://github.com/tmux-python/libtmux/pull/758 is merged)
+    [
+      "test_hook_set_show_unset_cycle"
+      "test_hooks_dataclass"
+      "test_new_pane_floating"
+      "test_display_popup"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # basename for sleep is coreutils, not sleep
+      "test_break_pane_no_name_uses_natural_name"
+      # Fail with: 'no server running on /tmp/tmux-1000/libtmux_test8sorutj1'.
+      "test_new_session_width_height"
+      # AssertionError: assert '' == '$'
+      "test_capture_pane"
+      # AssertionError: assert '' == '$'
+      "test_capture_pane_start"
+      # AssertionError: assert '' == '$'
+      "test_capture_pane_end"
+      # IndexError: list index out of range
+      "test_new_window_with_environment"
+    ];
 
   pythonImportsCheck = [ "libtmux" ];
 
