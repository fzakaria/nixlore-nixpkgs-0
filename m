From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: support --specialisation for build-vm{,with-bootloader}
Date: Tue, 01 Sep 2026 20:35:56 +0000
Message-ID: <558909.patch.6ff4774f7e1f@nixpkgs.nixlore.dev>
In-Reply-To: <558909@nixpkgs.nixlore.dev>
References: <558909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558909/commits/6ff4774f7e1fd98eb47568e0815c1821df6bb78d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #555715.
---
 .../src/nixos_rebuild/services.py             | 20 ++---
 .../nixos-rebuild-ng/src/tests/test_main.py   | 53 +++++++++++++
 .../src/tests/test_services.py                | 74 +++++++++++++------
 3 files changed, 116 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 9994941ebb4d..018705d3a03a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -92,7 +92,7 @@ def _get_system_attr(
     action: Action,
     args: argparse.Namespace,
     flake: Flake | None,
-    build_attr: BuildAttr,
+    build_attr: BuildAttr | None,
     grouped_nix_args: GroupedNixArgs,
 ) -> str:
     match action:
@@ -102,22 +102,24 @@ def _get_system_attr(
                 eval_flags=grouped_nix_args.flake_eval_flags,
             )
             _validate_image_variant(args.image_variant, variants)
-            attr = f"config.system.build.images.{args.image_variant}"
-        case Action.BUILD_IMAGE:
+            return f"config.system.build.images.{args.image_variant}"
+        case Action.BUILD_IMAGE if build_attr:
             variants = nix.get_build_image_variants(
                 build_attr,
                 instantiate_flags=grouped_nix_args.common_flags,
             )
             _validate_image_variant(args.image_variant, variants)
-            attr = f"config.system.build.images.{args.image_variant}"
+            return f"config.system.build.images.{args.image_variant}"
         case Action.BUILD_VM:
-            attr = "config.system.build.vm"
+            if args.specialisation:
+                return f"config.specialisation.{args.specialisation}.configuration.system.build.vm"
+            return "config.system.build.vm"
         case Action.BUILD_VM_WITH_BOOTLOADER:
-            attr = "config.system.build.vmWithBootLoader"
+            if args.specialisation:
+                return f"config.specialisation.{args.specialisation}.configuration.system.build.vmWithBootLoader"
+            return "config.system.build.vmWithBootLoader"
         case _:
-            attr = "config.system.build.toplevel"
-
-    return attr
+            return "config.system.build.toplevel"
 
 
 def _rollback_system(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index bacfd86ef934..825c8e41d3d2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -416,6 +416,59 @@ def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
     )
 
 
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+def test_execute_nix_build_vm_with_bootloader_and_specialisation(
+    mock_run: Mock, tmp_path: Path
+) -> None:
+    config_path = tmp_path / "test"
+    config_path.touch()
+
+    def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
+        if args[0] == "nix-build":
+            return CompletedProcess([], 0, str(config_path))
+        elif args[0] == "nix-instantiate":
+            return CompletedProcess([], 1)
+        else:
+            return CompletedProcess([], 0)
+
+    mock_run.side_effect = run_side_effect
+
+    nr.execute(
+        [
+            "nixos-rebuild",
+            "build-vm-with-bootloader",
+            "--specialisation",
+            "custom-specialisation",
+            "--no-flake",
+            "--no-reexec",
+        ]
+    )
+
+    assert mock_run.call_count == 2
+    mock_run.assert_has_calls(
+        [
+            call(
+                ["nix-instantiate", "--find-file", "nixos-system"],
+                check=False,
+                capture_output=True,
+                **DEFAULT_RUN_KWARGS,
+            ),
+            call(
+                [
+                    "nix-build",
+                    "<nixpkgs/nixos>",
+                    "--attr",
+                    "config.specialisation.custom-specialisation.configuration.system.build.vmWithBootLoader",
+                ],
+                check=True,
+                stdout=PIPE,
+                **DEFAULT_RUN_KWARGS,
+            ),
+        ]
+    )
+
+
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
 def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 6bd823b1d48d..60ba1de9351b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -1,3 +1,4 @@
+import argparse
 import os
 from pathlib import Path
 from subprocess import CompletedProcess
@@ -10,13 +11,63 @@ import nixos_rebuild.services as s
 
 from .helpers import get_qualified_name
 
+grouped_nix_args = n.models.GroupedNixArgs(
+    build_flags={"build": True},
+    common_flags={"common": True},
+    copy_flags={"copy": True},
+    flake_eval_flags={"flake_eval": True},
+    flake_build_flags={"flake_build": True},
+)
+
+
+# TODO: add tests for Action.BUILD_IMAGE
+def test__get_system_attr() -> None:
+    args = argparse.Namespace(specialisation=None)
+    tests = {
+        n.models.Action.BOOT: "config.system.build.toplevel",
+        n.models.Action.BUILD_VM: "config.system.build.vm",
+        n.models.Action.BUILD_VM_WITH_BOOTLOADER: "config.system.build.vmWithBootLoader",
+    }
+    for action, expected_system_attr in tests.items():
+        assert (
+            s._get_system_attr(
+                action=action,
+                args=args,
+                flake=None,
+                build_attr=None,
+                grouped_nix_args=grouped_nix_args,
+            )
+            == expected_system_attr
+        )
+
+    args = argparse.Namespace(specialisation="custom-specialisation")
+    tests = {
+        n.models.Action.BOOT: "config.system.build.toplevel",
+        n.models.Action.BUILD_VM: "config.specialisation.custom-specialisation.configuration.system.build.vm",
+        n.models.Action.BUILD_VM_WITH_BOOTLOADER: "config.specialisation.custom-specialisation.configuration.system.build.vmWithBootLoader",
+    }
+    for action, expected_system_attr in tests.items():
+        assert (
+            s._get_system_attr(
+                action=action,
+                args=args,
+                flake=None,
+                build_attr=None,
+                grouped_nix_args=grouped_nix_args,
+            )
+            == expected_system_attr
+        )
+
 
 @patch.dict(os.environ, {}, clear=True)
 @patch("os.execve", autospec=True)
 @patch(get_qualified_name(n.nix.run_wrapper, n.nix), autospec=True)
 @patch(get_qualified_name(s.nix.build), autospec=True)
 def test_reexec(
-    mock_build: Mock, mock_run: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch
+    mock_build: Mock,
+    mock_run: Mock,
+    mock_execve: Mock,
+    monkeypatch: MonkeyPatch,
 ) -> None:
     mock_run.return_value = CompletedProcess([], 0, stdout="")
 
@@ -25,13 +76,6 @@ def test_reexec(
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
-    grouped_nix_args = n.models.GroupedNixArgs(
-        build_flags={"build": True},
-        common_flags={"common": True},
-        copy_flags={"copy": True},
-        flake_eval_flags={"flake_eval": True},
-        flake_build_flags={"flake_build": True},
-    )
     s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_has_calls(
         [
@@ -78,13 +122,6 @@ def test_reexec_flake(
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
-    grouped_nix_args = n.models.GroupedNixArgs(
-        build_flags={"build": True},
-        common_flags={"common": True},
-        copy_flags={"copy": True},
-        flake_eval_flags={"flake_eval": True},
-        flake_build_flags={"flake_build": True},
-    )
     s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_called_once_with(
         s.NIXOS_REBUILD_ATTR,
@@ -124,13 +161,6 @@ def test_reexec_skip_if_already_reexec(mock_build: Mock, mock_execve: Mock) -> N
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
-    grouped_nix_args = n.models.GroupedNixArgs(
-        build_flags={"build": True},
-        common_flags={"common": True},
-        copy_flags={"copy": True},
-        flake_eval_flags={"flake_eval": True},
-        flake_build_flags={"flake_build": True},
-    )
     s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_not_called()
     mock_execve.assert_not_called()
