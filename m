From: "David Reiss" <dnr@dnr.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/66] nixos-rebuild-ng: fix write_version_suffix with --file
Date: Mon, 30 Nov 2026 12:37:25 +0000
Message-ID: <595541.patch.b30b1a265bfb@nixpkgs.nixlore.dev>
In-Reply-To: <595541@nixpkgs.nixlore.dev>
References: <595541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595541/commits/b30b1a265bfb43bdd47ad43c6f0e83a4ce8d8450
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

write_version_suffix now respects --file and --attr instead of just
looking at NIX_PATH. This avoids a confusing error message when using
--file with an empty NIX_PATH.
---
 .../src/nixos_rebuild/__init__.py             |  2 +-
 .../src/nixos_rebuild/models.py               |  6 +++
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 40 +++++++++++----
 .../src/nixos_rebuild/services.py             |  9 +++-
 .../nixos-rebuild-ng/src/tests/test_main.py   | 51 +++++++++++++++----
 5 files changed, 85 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index a55490e81a1e..51234e653760 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -391,7 +391,7 @@ def execute(argv: list[str]) -> None:
         logger.warning("'--upgrade(-all)' flag has no effect for flake-based systems")
 
     if can_run and not flake:
-        services.write_version_suffix(grouped_nix_args)
+        services.write_version_suffix(build_attr, grouped_nix_args)
 
     match action:
         case (
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 186b25503dc4..36e2a577e921 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -85,6 +85,12 @@ class BuildAttr:
             return cls(Path("/etc/nixos/system.nix"), attr)
         return cls("<nixpkgs/nixos>", attr)
 
+    def resolved_path(self) -> str:
+        if isinstance(self.path, Path):
+            return f'"{self.path.resolve()}"'
+        else:
+            return self.path
+
 
 @dataclass(frozen=True)
 class Flake:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index e48b6528cd92..13147a099f22 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -289,11 +289,7 @@ def get_build_image_name(
     specialisation: str | None,
     instantiate_flags: Args | None = None,
 ) -> str:
-    path = (
-        f'"{build_attr.path.resolve()}"'
-        if isinstance(build_attr.path, Path)
-        else build_attr.path
-    )
+    path = build_attr.resolved_path()
     r = run_wrapper(
         [
             "nix-instantiate",
@@ -347,11 +343,7 @@ def get_build_image_variants(
     specialisation: str | None,
     instantiate_flags: Args | None = None,
 ) -> ImageVariants:
-    path = (
-        f'"{build_attr.path.resolve()}"'
-        if isinstance(build_attr.path, Path)
-        else build_attr.path
-    )
+    path = build_attr.resolved_path()
     r = run_wrapper(
         [
             "nix-instantiate",
@@ -374,6 +366,34 @@ def get_build_image_variants(
     return j
 
 
+def get_nixpkgs_path_from_build_attr(
+    build_attr: BuildAttr,
+    instantiate_flags: Args | None = None,
+) -> Path | None:
+    path = build_attr.resolved_path()
+    r = run_wrapper(
+        [
+            "nix-instantiate",
+            "--eval",
+            "--strict",
+            "--expr",
+            textwrap.dedent(f"""
+            let
+              value = import {path};
+              set = if builtins.isFunction value then value {{}} else value;
+            in
+              set.{build_attr.to_attr("pkgs.path")}
+            """),
+            *dict_to_flags(instantiate_flags),
+        ],
+        stdout=PIPE,
+        check=False,
+    )
+    if r.returncode:
+        return None
+    return Path(r.stdout.strip())
+
+
 def get_build_image_variants_flake(
     flake: Flake,
     specialisation: str | None,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 3e69d8c9cdac..ba3471af5a4e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -408,8 +408,13 @@ def repl(
         nix.repl(build_attr, grouped_nix_args.build_flags)
 
 
-def write_version_suffix(grouped_nix_args: GroupedNixArgs) -> None:
-    nixpkgs_path = nix.find_file("nixpkgs", grouped_nix_args.build_flags)
+def write_version_suffix(
+    build_attr: BuildAttr, grouped_nix_args: GroupedNixArgs
+) -> None:
+    nixpkgs_path = nix.get_nixpkgs_path_from_build_attr(
+        build_attr,
+        instantiate_flags=grouped_nix_args.build_flags,
+    )
     rev = nix.get_nixpkgs_rev(nixpkgs_path)
     if nixpkgs_path and rev:
         try:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 533e31f54102..212d1b0eaaa5 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -244,8 +244,21 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
             **DEFAULT_RUN_KWARGS,
         ),
         call(
-            ["nix-instantiate", "--find-file", "nixpkgs", "-vvv"],
-            capture_output=True,
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "--expr",
+                textwrap.dedent("""
+                let
+                  value = import <nixos-system>;
+                  set = if builtins.isFunction value then value {} else value;
+                in
+                  set.pkgs.path
+                """),
+                "-vvv",
+            ],
+            stdout=PIPE,
             check=False,
             **DEFAULT_RUN_KWARGS,
         ),
@@ -977,15 +990,23 @@ def test_execute_nix_switch_build_target_host_custom_profile(
         call(
             [
                 "nix-instantiate",
-                "--find-file",
-                "nixpkgs",
+                "--eval",
+                "--strict",
+                "--expr",
+                textwrap.dedent("""
+                let
+                  value = import <nixpkgs/nixos>;
+                  set = if builtins.isFunction value then value {} else value;
+                in
+                  set.pkgs.path
+                """),
                 "--include",
                 "nixos-config=./configuration.nix",
                 "--include",
                 "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
             ],
             check=False,
-            capture_output=True,
+            stdout=PIPE,
             **DEFAULT_RUN_KWARGS,
         ),
         call(
@@ -1477,9 +1498,7 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     (nixpkgs_path / ".git").mkdir(parents=True)
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate" and "nixos-system" in args:
-            return CompletedProcess([], 1)
-        elif args[0] == "nix-instantiate":
+        if args[0] == "nix-instantiate":
             return CompletedProcess([], 0, str(nixpkgs_path))
         elif args[0] == "git":
             return CompletedProcess([], 0, "")
@@ -1509,9 +1528,21 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
             **DEFAULT_RUN_KWARGS,
         ),
         call(
-            ["nix-instantiate", "--find-file", "nixpkgs"],
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "--expr",
+                textwrap.dedent("""
+                let
+                  value = import <nixos-system>;
+                  set = if builtins.isFunction value then value {} else value;
+                in
+                  set.pkgs.path
+                """),
+            ],
             check=False,
-            capture_output=True,
+            stdout=PIPE,
             **DEFAULT_RUN_KWARGS,
         ),
         call(
