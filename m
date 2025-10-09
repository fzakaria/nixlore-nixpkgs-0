From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: move _NIXOS_REBUILD_REEXEC to services.reexec
Date: Thu, 09 Oct 2025 17:48:44 +0000
Message-ID: <450376.patch.c6f05840a431@nixpkgs.nixlore.dev>
In-Reply-To: <450376@nixpkgs.nixlore.dev>
References: <450376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450376/commits/c6f05840a43144a72b385f7dd263140e76a8ccbf
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  8 +------
 .../src/nixos_rebuild/services.py             |  8 +++++--
 .../src/tests/test_services.py                | 21 +++++++++++++++----
 3 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 78f30989ba02..6d7ad01baebd 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -1,6 +1,5 @@
 import argparse
 import logging
-import os
 import sys
 from subprocess import CalledProcessError, run
 from typing import Final, assert_never
@@ -290,12 +289,7 @@ def execute(argv: list[str]) -> None:
 
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
-    if (
-        WITH_REEXEC
-        and can_run
-        and not args.no_reexec
-        and not os.environ.get("_NIXOS_REBUILD_REEXEC")
-    ):
+    if WITH_REEXEC and can_run and not args.no_reexec:
         services.reexec(argv, args, build_flags, flake_build_flags)
 
     profile = Profile.from_arg(args.profile_name)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index d99089a44d34..b145f735c283 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -13,6 +13,7 @@ from .process import Remote, cleanup_ssh
 from .utils import Args, tabulate
 
 NIXOS_REBUILD_ATTR: Final = "config.system.build.nixos-rebuild"
+NIXOS_REBUILD_REEXEC_ENV: Final = "_NIXOS_REBUILD_REEXEC"
 
 logger: Final = logging.getLogger(__name__)
 logger.setLevel(logging.INFO)
@@ -24,6 +25,9 @@ def reexec(
     build_flags: Args,
     flake_build_flags: Args,
 ) -> None:
+    if os.environ.get(NIXOS_REBUILD_REEXEC_ENV):
+        return
+
     drv = None
     # Parsing the args here but ignore ask_sudo_password since it is not
     # needed and we would end up asking sudo password twice
@@ -57,7 +61,7 @@ def reexec(
             cleanup_ssh()
             tmpdir.TMPDIR.cleanup()
             try:
-                os.execve(new, argv, os.environ | {"_NIXOS_REBUILD_REEXEC": "1"})
+                os.execve(new, argv, os.environ | {NIXOS_REBUILD_REEXEC_ENV: "1"})
             except Exception:
                 # Possible errors that we can have here:
                 # - Missing the binary
@@ -69,7 +73,7 @@ def reexec(
                 )
                 # We already run clean-up, let's re-exec in the current version
                 # to avoid issues
-                os.execve(current, argv, os.environ | {"_NIXOS_REBUILD_REEXEC": "1"})
+                os.execve(current, argv, os.environ | {NIXOS_REBUILD_REEXEC_ENV: "1"})
 
 
 def _validate_image_variant(image_variant: str, variants: ImageVariants) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 15907f21fe3c..655c127c2744 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -39,7 +39,7 @@ def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -
     mock_execve.assert_called_once_with(
         Path("/path/new/bin/nixos-rebuild-ng"),
         ["/path/bin/nixos-rebuild-ng", "switch", "--no-flake"],
-        {"_NIXOS_REBUILD_REEXEC": "1"},
+        {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
     )
 
     mock_execve.reset_mock()
@@ -50,7 +50,7 @@ def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -
     mock_execve.assert_any_call(
         Path("/path/bin/nixos-rebuild-ng"),
         ["/path/bin/nixos-rebuild-ng", "switch", "--no-flake"],
-        {"_NIXOS_REBUILD_REEXEC": "1"},
+        {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
     )
 
 
@@ -81,7 +81,7 @@ def test_reexec_flake(
     mock_execve.assert_called_once_with(
         Path("/path/new/bin/nixos-rebuild-ng"),
         ["/path/bin/nixos-rebuild-ng", "switch", "--flake"],
-        {"_NIXOS_REBUILD_REEXEC": "1"},
+        {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
     )
 
     mock_execve.reset_mock()
@@ -92,5 +92,18 @@ def test_reexec_flake(
     mock_execve.assert_any_call(
         Path("/path/bin/nixos-rebuild-ng"),
         ["/path/bin/nixos-rebuild-ng", "switch", "--flake"],
-        {"_NIXOS_REBUILD_REEXEC": "1"},
+        {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
     )
+
+
+@patch.dict(os.environ, {s.NIXOS_REBUILD_REEXEC_ENV: "1"}, clear=True)
+@patch("os.execve", autospec=True)
+@patch(get_qualified_name(s.nix.build_flake), autospec=True)
+def test_reexec_skip_if_already_reexec(mock_build: Mock, mock_execve: Mock) -> None:
+    argv = ["/path/bin/nixos-rebuild-ng", "switch", "--flake"]
+    args, _ = n.parse_args(argv)
+    mock_build.return_value = Path("/path")
+
+    s.reexec(argv, args, {"build": True}, {"flake": True})
+    mock_build.assert_not_called()
+    mock_execve.assert_not_called()
