From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] nixos-rebuild-ng: flake repl: resolve flake url with `nix flake metadata`
Date: Thu, 30 Jul 2026 22:40:34 +0000
Message-ID: <547573.patch.83a89abeef7b@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/83a89abeef7b94f0f6847e4c7ef6dd3933755cef
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aims to fix the issue when for a flake in a git repo,
`nixos-rebuild repl` would not respect `.gitignore`,
because it would effectively use `path:` instead of `git+file:`,
due to how `builtins.getFlake` works.

https://github.com/NixOS/nixpkgs/issues/545430
---
 .../src/nixos_rebuild/models.py               |  4 ++++
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 22 +++++++++++++++++++
 .../src/nixos_rebuild/repl.nix.template       |  2 +-
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 11 ++++++++--
 4 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index ad28e368c2f5..ec84383e5f16 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -166,6 +166,10 @@ class GenerationJson(TypedDict):
     current: bool
 
 
+class FlakeMetadataJson(TypedDict):
+    resolvedUrl: str
+
+
 @dataclass(frozen=True)
 class GroupedNixArgs:
     build_flags: Args
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 5a4be4d1a557..f79f8e7c8808 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -19,6 +19,7 @@ from .models import (
     Action,
     BuildAttr,
     Flake,
+    FlakeMetadataJson,
     Generation,
     GenerationJson,
     ImageVariants,
@@ -576,12 +577,33 @@ def repl(build_attr: BuildAttr, nix_flags: Args | None = None) -> None:
     run_wrapper([*run_args, *dict_to_flags(nix_flags)])
 
 
+def get_flake_metadata(
+    flake: Flake, flake_flags: Args | None = None
+) -> FlakeMetadataJson:
+    r = run_wrapper(
+        [
+            "nix",
+            *FLAKE_FLAGS,
+            "flake",
+            "metadata",
+            "--json",
+            flake.resolve_path_if_exists(),
+            *dict_to_flags(flake_flags),
+        ],
+        stdout=PIPE,
+    )
+    j: FlakeMetadataJson = json.loads(r.stdout.strip())
+    return j
+
+
 def repl_flake(flake: Flake, flake_flags: Args | None = None) -> None:
     expr = Template(
         files(__package__).joinpath(FLAKE_REPL_TEMPLATE).read_text()
     ).substitute(
         flake=flake,
         flake_path=flake.resolve_path_if_exists(),
+        # Normalize flake url to respect VSC if present:
+        flake_resolved=get_flake_metadata(flake, flake_flags)["resolvedUrl"],
         flake_attr=flake.attr,
         bold="\033[1m",
         blue="\033[34;1m",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
index 76c5ab2977ac..37d93f9597a3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
@@ -1,6 +1,6 @@
 # vim: set syntax=nix:
 let
-  flake = builtins.getFlake ''${flake_path}'';
+  flake = builtins.getFlake ''${flake_resolved}'';
   configuration = flake.${flake_attr};
   motd = ''
     $${"\n"}
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 848a09bb742b..7917764a6f72 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -1,3 +1,4 @@
+import json
 import sys
 import textwrap
 import uuid
@@ -639,12 +640,18 @@ def test_repl(mock_run: Mock) -> None:
     mock_run.assert_called_with(["nix", "repl", "--file", Path("file.nix"), "myAttr"])
 
 
-@patch(get_qualified_name(n.run_wrapper, n), autospec=True)
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess(
+        [], 0, stdout=json.dumps({"resolvedUrl": "path:/flake.nix"})
+    ),
+)
 def test_repl_flake(mock_run: Mock) -> None:
     n.repl_flake(m.Flake("flake.nix", "myAttr"), {"nix_flag": True})
     # See nixos-rebuild-ng.tests.repl for a better test,
     # this is mostly for sanity check
-    assert mock_run.call_count == 1
+    assert mock_run.call_count == 2
 
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
