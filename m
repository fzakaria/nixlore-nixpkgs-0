From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-rebuild-ng: don't reexec when target and host don't match
Date: Tue, 06 Oct 2026 10:51:17 +0000
Message-ID: <570837.patch.5ad4f9c40e8d@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837/commits/5ad4f9c40e8da539d02de9c39a095ca2786b7f80
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  |  2 +
 .../src/nixos_rebuild/constants.py            |  4 +
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 43 +++++++++
 .../src/nixos_rebuild/services.py             | 35 +++++++-
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 59 ++++++++++++
 .../src/tests/test_services.py                | 89 ++++++++++++++++++-
 6 files changed, 228 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 6abad34892bb..bf3eb4148206 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -8,6 +8,7 @@
   python3Packages,
   runCommand,
   scdoc,
+  stdenv,
   withShellFiles ? true,
   # passthru.tests
   nixosTests,
@@ -46,6 +47,7 @@ python3Packages.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace nixos_rebuild/constants.py \
       --subst-var-by executable ${executable} \
+      --subst-var-by system ${stdenv.hostPlatform.system} \
       --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
   '';
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index 88f59111669f..a231b754f76e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -8,3 +8,7 @@ EXECUTABLE: Final[str] = "@executable@"
 # Use either `== "true"` if the default (e.g.: `python -m nixos_rebuild`) is
 # `False` or `!= "false"` if the default is `True`
 WITH_SHELL_FILES: Final[bool] = "@withShellFiles@" == "true"
+# Host system architecture
+# None if architecture is unknown
+SYSTEM: Final[str | None] = None if "@system@".startswith("@") else "@system@"
+
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index e7782b545828..0d4a6cbd8e7d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -388,6 +388,49 @@ def get_build_image_variants_flake(
     j: ImageVariants = json.loads(r.stdout.strip())
     return j
 
+def get_system(
+    build_attr: BuildAttr,
+    instantiate_flags: Args | None = None,
+) -> str:
+    "Get the Nix system (e.g.: x86_64-linux) a NixOS configuration runs on."
+    path = (
+        f'"{build_attr.path.resolve()}"'
+        if isinstance(build_attr.path, Path)
+        else build_attr.path
+    )
+    r = run_wrapper(
+        [
+            "nix-instantiate",
+            "--eval",
+            "--strict",
+            "--json",
+            build_attr.path,
+            "--attr",
+            build_attr.to_attr("pkgs.stdenv.hostPlatform.system"),
+            *dict_to_flags(instantiate_flags),
+        ],
+        stdout=PIPE,
+    )
+    j: str = json.loads(r.stdout.strip())
+    return j
+
+def get_system_flake(
+    flake: Flake,
+    eval_flags: Args | None = None,
+) -> ImageVariants:
+    r = run_wrapper(
+        [
+            "nix",
+            *FLAKE_FLAGS,
+            "eval",
+            "--json",
+            flake.to_attr("pkgs.stdenv.hostPlatform.system"),
+            *dict_to_flags(eval_flags),
+        ],
+        stdout=PIPE,
+    )
+    j: str = json.loads(r.stdout.strip())
+    return j
 
 def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
     """Get Nixpkgs path as a Git revision.
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 018705d3a03a..b6ced8e54ed7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -4,10 +4,11 @@ import logging
 import os
 import sys
 from pathlib import Path
+from subprocess import CalledProcessError
 from typing import Final
 
 from . import nix, tmpdir
-from .constants import EXECUTABLE
+from .constants import EXECUTABLE, SYSTEM
 from .models import (
     Action,
     BuildAttr,
@@ -34,8 +35,21 @@ def reexec(
     if os.environ.get(NIXOS_REBUILD_REEXEC_ENV):
         return
 
+    flake = Flake.from_arg(args.flake, Remote.from_arg(args.target_host))
+    build_attr = None if flake else BuildAttr.from_arg(args.attr, args.file)
+
+    if SYSTEM is not None:
+        target_system = _get_config_system(flake, build_attr, grouped_nix_args)
+        if target_system is not None and target_system != SYSTEM:
+            logger.debug(
+                "not re-exec'ing, configuration is for %s but running on %s",
+                target_system,
+                SYSTEM,
+            )
+            return
+
     drv = None
-    if flake := Flake.from_arg(args.flake, Remote.from_arg(args.target_host)):
+    if flake:
         drv = nix.build_flake(
             NIXOS_REBUILD_ATTR,
             flake,
@@ -44,7 +58,7 @@ def reexec(
             | {"no_link": True},
         )
     else:
-        build_attr = BuildAttr.from_arg(args.attr, args.file)
+        assert build_attr is not None
         drv = nix.build(
             NIXOS_REBUILD_ATTR,
             build_attr,
@@ -79,6 +93,21 @@ def reexec(
                 # to avoid issues
                 os.execve(current, argv, os.environ | {NIXOS_REBUILD_REEXEC_ENV: "1"})
 
+def _get_config_system(
+    flake: Flake | None,
+    build_attr: BuildAttr | None,
+    grouped_nix_args: GroupedNixArgs,
+) -> str | None:
+    "Get the configuration's Nix system, or None if it can't be determined."
+    try:
+        if flake:
+            return nix.get_system_flake(flake, grouped_nix_args.flake_eval_flags)
+        assert build_attr is not None
+        return nix.get_system(build_attr, grouped_nix_args.common_flags)
+    except (OSError, CalledProcessError, json.JSONDecodeError):
+        logger.debug("could not evaluate the configuration's system", exc_info=True)
+        return None
+
 
 def _validate_image_variant(image_variant: str, variants: ImageVariants) -> None:
     if image_variant not in variants:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index fcad913e1b68..fb9a31163c56 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -433,6 +433,65 @@ def test_get_build_image_variants_flake(mock_run: Mock) -> None:
         stdout=PIPE,
     )
 
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess([], 0, '"armv7l-linux"'),
+)
+def test_get_system(mock_run: Mock, tmp_path: Path) -> None:
+    build_attr = m.BuildAttr("<nixpkgs/nixos>", None)
+    assert n.get_system(build_attr) == "armv7l-linux"
+    mock_run.assert_called_with(
+        [
+            "nix-instantiate",
+            "--eval",
+            "--strict",
+            "--json",
+            "<nixpkgs/nixos>",
+            "--attr",
+            "pkgs.stdenv.hostPlatform.system",
+        ],
+        stdout=PIPE,
+    )
+
+    build_attr = m.BuildAttr(tmp_path, "preAttr")
+    assert n.get_system(build_attr, {"inst_flag": True}) == "armv7l-linux"
+    mock_run.assert_called_with(
+        [
+            "nix-instantiate",
+            "--eval",
+            "--strict",
+            "--json",
+            tmp_path,
+            "--attr",
+            "preAttr.pkgs.stdenv.hostPlatform.system",
+            "--inst-flag",
+        ],
+        stdout=PIPE,
+    )
+
+
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess([], 0, '"armv7l-linux"'),
+)
+def test_get_system_flake(mock_run: Mock) -> None:
+    flake = m.Flake("/flake.nix", "myAttr")
+    assert n.get_system_flake(flake, {"eval_flag": True}) == "armv7l-linux"
+    mock_run.assert_called_with(
+        [
+            "nix",
+            "--extra-experimental-features",
+            "nix-command flakes",
+            "eval",
+            "--json",
+            "/flake.nix#myAttr.pkgs.stdenv.hostPlatform.system",
+            "--eval-flag",
+        ],
+        stdout=PIPE,
+    )
+
 
 def test_get_nixpkgs_rev(tmpdir: Path) -> None:
     assert n.get_nixpkgs_rev(None) is None
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 2d158da1be70..0e23b9f12958 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -1,7 +1,7 @@
 import argparse
 import os
 from pathlib import Path
-from subprocess import CompletedProcess
+from subprocess import CompletedProcess, CalledProcessError
 from unittest.mock import ANY, Mock, call, patch
 
 from pytest import MonkeyPatch
@@ -72,6 +72,7 @@ def test_reexec(
     mock_run.return_value = CompletedProcess([], 0, stdout="")
 
     monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild-ng")
+    monkeypatch.setattr(s, "SYSTEM", None)
     argv = ["/path/bin/nixos-rebuild-ng", "switch", "--no-flake"]
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
@@ -116,6 +117,7 @@ def test_reexec_flake(
     mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch
 ) -> None:
     monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild-ng")
+    monkeypatch.setattr(s, "SYSTEM", None)
     argv = ["/path/bin/nixos-rebuild-ng", "switch", "--flake"]
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
@@ -162,3 +164,88 @@ def test_reexec_skip_if_already_reexec(mock_build: Mock, mock_execve: Mock) -> N
     s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_not_called()
     mock_execve.assert_not_called()
+
+
+@patch.dict(os.environ, {}, clear=True)
+@patch("os.execve", autospec=True)
+@patch(get_qualified_name(n.nix.run_wrapper, n.nix), autospec=True)
+@patch(get_qualified_name(s.nix.build), autospec=True)
+@patch(get_qualified_name(s.nix.get_system), autospec=True)
+def test_reexec_skip_if_other_system(
+    mock_get_system: Mock,
+    mock_build: Mock,
+    mock_run: Mock,
+    mock_execve: Mock,
+    monkeypatch: MonkeyPatch,
+) -> None:
+    mock_run.return_value = CompletedProcess([], 0, stdout="")
+    monkeypatch.setattr(s, "SYSTEM", "x86_64-linux")
+    mock_get_system.return_value = "armv7l-linux"
+    argv = ["/path/bin/nixos-rebuild-ng", "switch", "--no-flake"]
+    args, _ = n.parse_args(argv)
+
+    s.reexec(argv, args, grouped_nix_args)
+    mock_get_system.assert_called_once_with(
+        n.models.BuildAttr(ANY, ANY), {"common": True}
+    )
+    # do not build nor exec a nixos-rebuild for another system
+    mock_build.assert_not_called()
+    mock_execve.assert_not_called()
+
+
+@patch.dict(os.environ, {}, clear=True)
+@patch("os.execve", autospec=True)
+@patch(get_qualified_name(s.nix.build_flake), autospec=True)
+@patch(get_qualified_name(s.nix.get_system_flake), autospec=True)
+def test_reexec_flake_same_system(
+    mock_get_system: Mock,
+    mock_build: Mock,
+    mock_execve: Mock,
+    monkeypatch: MonkeyPatch,
+) -> None:
+    monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild-ng")
+    monkeypatch.setattr(s, "SYSTEM", "x86_64-linux")
+    mock_get_system.return_value = "x86_64-linux"
+    argv = ["/path/bin/nixos-rebuild-ng", "switch", "--flake"]
+    args, _ = n.parse_args(argv)
+    mock_build.return_value = Path("/path/new")
+
+    s.reexec(argv, args, grouped_nix_args)
+    mock_get_system.assert_called_once_with(
+        n.models.Flake(ANY, ANY), {"flake_eval": True}
+    )
+    mock_execve.assert_called_once_with(
+        Path("/path/new/bin/nixos-rebuild-ng"),
+        ["/path/bin/nixos-rebuild-ng", "switch", "--flake"],
+        {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
+    )
+
+
+@patch.dict(os.environ, {}, clear=True)
+@patch("os.execve", autospec=True)
+@patch(get_qualified_name(s.nix.build_flake), autospec=True)
+@patch(
+    get_qualified_name(s.nix.get_system_flake),
+    autospec=True,
+    side_effect=CalledProcessError(1, "nix"),
+)
+def test_reexec_flake_unknown_system(
+    mock_get_system: Mock,
+    mock_build: Mock,
+    mock_execve: Mock,
+    monkeypatch: MonkeyPatch,
+) -> None:
+    monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild-ng")
+    monkeypatch.setattr(s, "SYSTEM", "x86_64-linux")
+    argv = ["/path/bin/nixos-rebuild-ng", "switch", "--flake"]
+    args, _ = n.parse_args(argv)
+    mock_build.return_value = Path("/path/new")
+
+    s.reexec(argv, args, grouped_nix_args)
+    # keep the previous behaviour if the system can't be evaluated
+    mock_get_system.assert_called_once()
+    mock_execve.assert_called_once_with(
+        Path("/path/new/bin/nixos-rebuild-ng"),
+        ["/path/bin/nixos-rebuild-ng", "switch", "--flake"],
+        {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
+    )
