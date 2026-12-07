From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: do not write .version-suffix anymore
Date: Mon, 07 Dec 2026 21:24:17 +0000
Message-ID: <598937.patch.50d3cbd8bece@nixpkgs.nixlore.dev>
In-Reply-To: <598937@nixpkgs.nixlore.dev>
References: <598937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598937/commits/50d3cbd8becedcf6e4f566164f0450392fce6ad5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed anymore since this is done in
`nixos/modules/misc/version.nix` directly.
---
 .../src/nixos_rebuild/__init__.py             |  7 +-
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 63 -------------
 .../src/nixos_rebuild/services.py             | 18 ----
 .../nixos-rebuild-ng/src/tests/test_main.py   | 91 +------------------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 41 ---------
 5 files changed, 3 insertions(+), 217 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index ce838d2dd5ba..b6771d606672 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -368,13 +368,13 @@ def execute(argv: list[str]) -> None:
     # the user may reasonably expect that no code from the Nixpkgs tree is
     # executed, so it's safe to run nixos-rebuild against a potentially
     # untrusted tree.
-    can_run = (
+    can_reexec = (
         action in (Action.SWITCH, Action.BOOT, Action.TEST) and not args.store_path
     )
 
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
-    if can_run and not args.no_reexec:
+    if can_reexec and not args.no_reexec:
         services.reexec(argv, args, grouped_nix_args)
 
     profile = Profile.from_arg(args.profile_name)
@@ -390,9 +390,6 @@ def execute(argv: list[str]) -> None:
     if flake and (args.upgrade or args.upgrade_all):
         logger.warning("'--upgrade(-all)' flag has no effect for flake-based systems")
 
-    if can_run and not flake:
-        services.write_version_suffix(build_attr, grouped_nix_args)
-
     match action:
         case (
             Action.SWITCH
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 13147a099f22..b4e7421d4c40 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -366,34 +366,6 @@ def get_build_image_variants(
     return j
 
 
-def get_nixpkgs_path_from_build_attr(
-    build_attr: BuildAttr,
-    instantiate_flags: Args | None = None,
-) -> Path | None:
-    path = build_attr.resolved_path()
-    r = run_wrapper(
-        [
-            "nix-instantiate",
-            "--eval",
-            "--strict",
-            "--expr",
-            textwrap.dedent(f"""
-            let
-              value = import {path};
-              set = if builtins.isFunction value then value {{}} else value;
-            in
-              set.{build_attr.to_attr("pkgs.path")}
-            """),
-            *dict_to_flags(instantiate_flags),
-        ],
-        stdout=PIPE,
-        check=False,
-    )
-    if r.returncode:
-        return None
-    return Path(r.stdout.strip())
-
-
 def get_build_image_variants_flake(
     flake: Flake,
     specialisation: str | None,
@@ -424,41 +396,6 @@ def get_build_image_attr(specialisation: str | None) -> str:
     return "config.system.build.images"
 
 
-def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
-    """Get Nixpkgs path as a Git revision.
-
-    Can be used to generate `.version-suffix` file."""
-    if not nixpkgs_path:
-        return None
-
-    if not (nixpkgs_path / ".git").exists():
-        return None
-
-    try:
-        # Get current revision
-        r = run_wrapper(
-            ["git", "-C", nixpkgs_path, "rev-parse", "--short", "HEAD"],
-            check=False,
-            # https://github.com/NixOS/nixpkgs/issues/365222
-            capture_output=True,
-        )
-    except FileNotFoundError:
-        # Git is not included in the closure so we need to check
-        logger.warning(f"Git not found; cannot figure out revision of '{nixpkgs_path}'")
-        return None
-
-    if rev := r.stdout.strip():
-        # Check if repo is dirty
-        if run_wrapper(
-            ["git", "-C", nixpkgs_path, "diff", "--quiet"],
-            check=False,
-        ).returncode:
-            rev += "M"
-        return f".git.{rev}"
-    else:
-        return None
-
-
 def get_generations(profile: Profile) -> list[Generation]:
     """Get all NixOS generations from profile.
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index ba3471af5a4e..130cefdd4e86 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -406,21 +406,3 @@ def repl(
         )
     else:
         nix.repl(build_attr, grouped_nix_args.build_flags)
-
-
-def write_version_suffix(
-    build_attr: BuildAttr, grouped_nix_args: GroupedNixArgs
-) -> None:
-    nixpkgs_path = nix.get_nixpkgs_path_from_build_attr(
-        build_attr,
-        instantiate_flags=grouped_nix_args.build_flags,
-    )
-    rev = nix.get_nixpkgs_rev(nixpkgs_path)
-    if nixpkgs_path and rev:
-        try:
-            (nixpkgs_path / ".version-suffix").write_text(rev)
-        except OSError as error:
-            logger.debug(
-                "ignoring error while writing '.version-suffix' to nixpkgs: %s",
-                error,
-            )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 09426af2de49..ff6f9862a200 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -217,15 +217,12 @@ def test_parse_args() -> None:
 @patch("subprocess.run", autospec=True)
 def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
-    (nixpkgs_path / ".git").mkdir(parents=True)
     config_path = tmp_path / "test"
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
         if args[0] == "nix-instantiate":
             return CompletedProcess([], 0, str(nixpkgs_path))
-        elif args[0] == "git" and "rev-parse" in args:
-            return CompletedProcess([], 0, "nixpkgs-rev")
         elif args[0] == "nix-build":
             return CompletedProcess([], 0, str(config_path))
         elif "systemd-run" in args and "--version" in args:
@@ -244,36 +241,6 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
             check=False,
             **DEFAULT_RUN_KWARGS,
         ),
-        call(
-            [
-                "nix-instantiate",
-                "--eval",
-                "--strict",
-                "--expr",
-                textwrap.dedent("""
-                let
-                  value = import <nixos-system>;
-                  set = if builtins.isFunction value then value {} else value;
-                in
-                  set.pkgs.path
-                """),
-                "-vvv",
-            ],
-            stdout=PIPE,
-            check=False,
-            **DEFAULT_RUN_KWARGS,
-        ),
-        call(
-            ["git", "-C", nixpkgs_path, "rev-parse", "--short", "HEAD"],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
-        call(
-            ["git", "-C", nixpkgs_path, "diff", "--quiet"],
-            check=False,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix-build",
@@ -944,7 +911,7 @@ def test_execute_nix_switch_build_target_host_custom_profile(
             return CompletedProcess([], 0, str(config_path))
         elif args[0] == "nix-instantiate" and "--find-file" in args:
             return CompletedProcess([], 1)
-        elif args[0] == "nix-instantiate":
+        elif args[0] == "nix-instantiate" and "<nixpkgs/nixos>" in args:
             return CompletedProcess([], 0, str(config_path))
         elif args[0] == "ssh" and "nix-store" in args:
             return CompletedProcess([], 0, "/tmp/tmpdir/config")
@@ -988,28 +955,6 @@ def test_execute_nix_switch_build_target_host_custom_profile(
             capture_output=True,
             **DEFAULT_RUN_KWARGS,
         ),
-        call(
-            [
-                "nix-instantiate",
-                "--eval",
-                "--strict",
-                "--expr",
-                textwrap.dedent("""
-                let
-                  value = import <nixpkgs/nixos>;
-                  set = if builtins.isFunction value then value {} else value;
-                in
-                  set.pkgs.path
-                """),
-                "--include",
-                "nixos-config=./configuration.nix",
-                "--include",
-                "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
-            ],
-            check=False,
-            stdout=PIPE,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix-instantiate",
@@ -1496,13 +1441,10 @@ def test_execute_nix_switch_flake_build_host(
 @patch("subprocess.run", autospec=True)
 def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
-    (nixpkgs_path / ".git").mkdir(parents=True)
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
         if args[0] == "nix-instantiate":
             return CompletedProcess([], 0, str(nixpkgs_path))
-        elif args[0] == "git":
-            return CompletedProcess([], 0, "")
         elif args[0] == "test":
             return CompletedProcess([], 1)
         else:
@@ -1528,37 +1470,6 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
             check=False,
             **DEFAULT_RUN_KWARGS,
         ),
-        call(
-            [
-                "nix-instantiate",
-                "--eval",
-                "--strict",
-                "--expr",
-                textwrap.dedent("""
-                let
-                  value = import <nixos-system>;
-                  set = if builtins.isFunction value then value {} else value;
-                in
-                  set.pkgs.path
-                """),
-            ],
-            check=False,
-            stdout=PIPE,
-            **DEFAULT_RUN_KWARGS,
-        ),
-        call(
-            [
-                "git",
-                "-C",
-                nixpkgs_path,
-                "rev-parse",
-                "--short",
-                "HEAD",
-            ],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix-env",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 70ef43b44c9c..1dce68ea851e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -434,47 +434,6 @@ def test_get_build_image_variants_flake(mock_run: Mock) -> None:
     )
 
 
-def test_get_nixpkgs_rev(tmpdir: Path) -> None:
-    assert n.get_nixpkgs_rev(None) is None
-    assert n.get_nixpkgs_rev(tmpdir) is None
-
-    (tmpdir / ".git").mkdir()
-
-    expected_calls = [
-        call(
-            ["git", "-C", tmpdir, "rev-parse", "--short", "HEAD"],
-            check=False,
-            capture_output=True,
-        ),
-        call(
-            ["git", "-C", tmpdir, "diff", "--quiet"],
-            check=False,
-        ),
-    ]
-
-    with patch(
-        get_qualified_name(n.run_wrapper, n),
-        autospec=True,
-        side_effect=[
-            CompletedProcess([], 0, "0f7c82403fd6"),
-            CompletedProcess([], returncode=0),
-        ],
-    ) as mock_run:
-        assert n.get_nixpkgs_rev(tmpdir) == ".git.0f7c82403fd6"
-        assert mock_run.mock_calls == expected_calls
-
-    with patch(
-        get_qualified_name(n.run_wrapper, n),
-        autospec=True,
-        side_effect=[
-            CompletedProcess([], 0, "0f7c82403fd6"),
-            CompletedProcess([], returncode=1),
-        ],
-    ) as mock_run:
-        assert n.get_nixpkgs_rev(tmpdir) == ".git.0f7c82403fd6M"
-        assert mock_run.mock_calls == expected_calls
-
-
 def test_get_generations(tmp_path: Path) -> None:
     nixos_path = tmp_path / "nixos-system"
     nixos_path.mkdir()
