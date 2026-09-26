From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos-rebuild-ng: extract kernelVersion, nixosVersion and specialisation from nixos-version
Date: Sat, 26 Sep 2026 20:40:44 +0000
Message-ID: <567238.patch.deae30d7b7e4@nixpkgs.nixlore.dev>
In-Reply-To: <567238@nixpkgs.nixlore.dev>
References: <567238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567238/commits/deae30d7b7e47a4509189b427e74da9a47870491
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR we needed to parse the filesystem to extract some
information to build the `nixos-rebuild list-generation` output.
We already used `nixos-version --configuration-revision` to extract the
`configurationRevision` key, but now we can use the `nixos-version
--json` output to extract all the information we need, now that the
previous commit added support for `kernelVersion` and `specialisation`
fields (`nixosVersion` was already available before hand).

This is a first step to allow `nixos-rebuild list-generation` to target
remote hosts. The second step will come after a new Nix version is
released with https://github.com/NixOS/nix/issues/5144 and that version
is used by default by nixpkgs. After that we can also run the `nix-env
--list-generations` remotely to get all generations before scrapping the
additional information needed by `nixos-rebuild list-generations`.
---
 .../src/nixos_rebuild/models.py               | 12 +++-
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 35 ++++-----
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 71 +++++++++++++++++--
 3 files changed, 90 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 56aecb868bb6..61b28050e6cf 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -5,7 +5,7 @@ from argparse import Namespace
 from dataclasses import dataclass
 from enum import Enum
 from pathlib import Path
-from typing import Any, ClassVar, Self, TypedDict, override
+from typing import Any, ClassVar, NotRequired, Self, TypedDict, override
 
 from . import nix
 from .process import Remote, run_wrapper
@@ -170,6 +170,16 @@ class FlakeMetadataJson(TypedDict):
     resolvedUrl: str
 
 
+class NixOSVersionJson(TypedDict):
+    nixosVersion: str
+    # Those keys are only set in nixos-version when it exists
+    configurationRevision: NotRequired[str]
+    kernelVersion: NotRequired[str]
+    # The reason this key are NotRequired even when they're always set in
+    # nixos-version is because older generations may not have them yet
+    specialisations: NotRequired[list[str]]
+
+
 @dataclass(frozen=True)
 class GroupedNixArgs:
     build_flags: Args
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 40cd1ad9e345..3616b7c9f1e7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -24,6 +24,7 @@ from .models import (
     GenerationJson,
     ImageVariants,
     NixOSRebuildError,
+    NixOSVersionJson,
     Profile,
     Remote,
 )
@@ -509,37 +510,25 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
         generation_path = (
             profile.path.parent / f"{profile.path.name}-{generation.id}-link"
         )
+
+        j: NixOSVersionJson
         try:
-            nixos_version = (generation_path / "nixos-version").read_text().strip()
-        except OSError as ex:
-            logger.debug("could not get nixos-version: %s", ex)
-            nixos_version = "Unknown"
-        try:
-            kernel_version = next(
-                (generation_path / "kernel-modules/lib/modules").iterdir()
-            ).name
-        except OSError as ex:
-            logger.debug("could not get kernel version: %s", ex)
-            kernel_version = "Unknown"
-        specialisations = [
-            s.name for s in (generation_path / "specialisation").glob("*") if s.is_dir()
-        ]
-        try:
-            configuration_revision = run_wrapper(
-                [generation_path / "sw/bin/nixos-version", "--configuration-revision"],
+            result = run_wrapper(
+                [generation_path / "sw/bin/nixos-version", "--json"],
                 capture_output=True,
-            ).stdout.strip()
+            ).stdout
+            j = json.loads(result)
         except (OSError, CalledProcessError) as ex:
             logger.debug("could not get configuration revision: %s", ex)
-            configuration_revision = "Unknown"
+            j = {"nixosVersion": "Unknown"}
 
         return GenerationJson(
             generation=generation.id,
             date=generation.timestamp,
-            nixosVersion=nixos_version,
-            kernelVersion=kernel_version,
-            configurationRevision=configuration_revision,
-            specialisations=specialisations,
+            nixosVersion=j["nixosVersion"],
+            kernelVersion=j.get("kernelVersion", "Unknown"),
+            configurationRevision=j.get("configurationRevision", "Unknown"),
+            specialisations=j.get("specialisations", []),
             current=generation.current,
         )
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 51b4cde3bfe0..3b243678bf07 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -3,7 +3,7 @@ import sys
 import textwrap
 import uuid
 from pathlib import Path
-from subprocess import PIPE, CompletedProcess
+from subprocess import PIPE, CalledProcessError, CompletedProcess
 from typing import Any
 from unittest.mock import ANY, Mock, call, patch
 
@@ -584,9 +584,72 @@ def test_get_generations_from_nix_env(tmp_path: Path) -> None:
         ),
     ],
 )
-def test_list_generations(mock_get_generations: Mock, tmp_path: Path) -> None:
-    # Probably better to test this function in a real system, this test is
-    # mostly to make sure it doesn't break horribly
+@patch(get_qualified_name(n.run_wrapper, n), autospec=True)
+def test_list_generations(
+    mock_run: Mock,
+    mock_get_generations: Mock,
+    tmp_path: Path,
+) -> None:
+    mock_run.return_value = CompletedProcess(
+        args=[],
+        returncode=0,
+        stdout=json.dumps({"nixosVersion": "26.11.20260926.dirty"}),
+    )
+    assert n.list_generations(m.Profile("system", tmp_path)) == [
+        {
+            "configurationRevision": "Unknown",
+            "current": True,
+            "date": "2024-11-07 23:54:17",
+            "generation": 2,
+            "kernelVersion": "Unknown",
+            "nixosVersion": "26.11.20260926.dirty",
+            "specialisations": [],
+        },
+        {
+            "configurationRevision": "Unknown",
+            "current": False,
+            "date": "2024-11-07 23:54:17",
+            "generation": 1,
+            "kernelVersion": "Unknown",
+            "nixosVersion": "26.11.20260926.dirty",
+            "specialisations": [],
+        },
+    ]
+
+    mock_run.return_value = CompletedProcess(
+        args=[],
+        returncode=0,
+        stdout=json.dumps(
+            {
+                "configurationRevision": "dirty",
+                "kernelVersion": "7.2.8",
+                "nixosVersion": "26.11.20260926.dirty",
+                "specialisations": [],
+            }
+        ),
+    )
+    assert n.list_generations(m.Profile("system", tmp_path)) == [
+        {
+            "configurationRevision": "dirty",
+            "current": True,
+            "date": "2024-11-07 23:54:17",
+            "generation": 2,
+            "kernelVersion": "7.2.8",
+            "nixosVersion": "26.11.20260926.dirty",
+            "specialisations": [],
+        },
+        {
+            "configurationRevision": "dirty",
+            "current": False,
+            "date": "2024-11-07 23:54:17",
+            "generation": 1,
+            "kernelVersion": "7.2.8",
+            "nixosVersion": "26.11.20260926.dirty",
+            "specialisations": [],
+        },
+    ]
+
+    mock_run.side_effect = CalledProcessError(returncode=1, cmd=[])
     assert n.list_generations(m.Profile("system", tmp_path)) == [
         {
             "configurationRevision": "Unknown",
