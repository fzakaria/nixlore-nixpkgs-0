From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-rebuild-ng: use `nix-env --list-generations` everywhere
Date: Sat, 26 Sep 2026 15:01:37 +0000
Message-ID: <567183.patch.7b7bf6b45208@nixpkgs.nixlore.dev>
In-Reply-To: <567183@nixpkgs.nixlore.dev>
References: <567183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567183/commits/7b7bf6b45208740d2e32d9632449f7d282ff4e5a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/nix/pull/16523 is merged, we can
remove the previous `nix.get_generations()` that was basically an
reimplementation of `nix-env --list-generations` in Python. This renames
the previous `nix.get_generations_from_nix_env()` to
`nix.get_generations()` too.

For context, the reason we had `nix.get_generations{,from_nix_env}`
before was:
- For `nixos-rebuild list-generations`, we want to run it as a normal
  (i.e., non-root) user.
- For `nixos-rebuild switch --rollback`, it doesn't matter if the user
  is root or not, but we want to also allow the user to run this for
  remote hosts (the Python code only worked locally).

So `nix.get_generations()` covered the first case (locally without
root), and `nix.get_generations_from_nix_env()` covered the second case
(remotely with root). Now `nix-env --list-generations` works without
root we can always use it.
---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 50 ++++-------------
 .../src/nixos_rebuild/services.py             |  2 +-
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 55 +++----------------
 3 files changed, 19 insertions(+), 88 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index fdc41a27f902..164a20679acc 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -432,39 +432,7 @@ def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
         return None
 
 
-def get_generations(profile: Profile) -> list[Generation]:
-    """Get all NixOS generations from profile.
-
-    Includes generation ID (e.g.: 1, 2), timestamp (e.g.: when it was created)
-    and if this is the current active profile or not.
-    """
-    if not profile.path.exists():
-        raise NixOSRebuildError(f"no profile '{profile.name}' found")
-
-    def parse_path(path: Path, profile: Profile) -> Generation:
-        entry_id = path.name.split("-")[1]
-        current = path.name == profile.path.readlink().name
-        timestamp = datetime.fromtimestamp(
-            timestamp=path.stat().st_ctime,
-            tz=local_tz,
-        ).strftime("%Y-%m-%d %H:%M:%S")
-
-        return Generation(
-            id=int(entry_id),
-            timestamp=timestamp,
-            current=current,
-        )
-
-    return sorted(
-        [
-            parse_path(p, profile)
-            for p in profile.path.parent.glob(f"{profile.name}-*-link")
-        ],
-        key=lambda d: d.id,
-    )
-
-
-def get_generations_from_nix_env(
+def get_generations(
     profile: Profile,
     target_host: Remote | None = None,
     elevate: Elevator = NO_ELEVATOR,
@@ -477,7 +445,10 @@ def get_generations_from_nix_env(
     if not profile.path.exists():
         raise NixOSRebuildError(f"no profile '{profile.name}' found")
 
-    # Using `nix-env --list-generations` needs root to lock the profile
+    # `nix-env --list-generations` historically needed root to run.
+    # This was fixed in https://github.com/NixOS/nix/pull/16523, but just in
+    # case the user has some old `nix` version for some reason, we still
+    # run `nix-env` as root if the user is using elevate
     r = run_wrapper(
         ["nix-env", "-p", profile.path, "--list-generations"],
         stdout=PIPE,
@@ -504,7 +475,7 @@ def get_generations_from_nix_env(
     )
 
 
-def list_generations(profile: Profile) -> list[GenerationJson]:
+def list_generations(profile: Profile, elevate: Elevator) -> list[GenerationJson]:
     """Get all NixOS generations from profile, including extra information.
 
     Includes OS information like the commit, kernel version, configuration
@@ -544,7 +515,10 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
     # but it is basically IO work so we can run in parallel
     with ThreadPoolExecutor() as executor:
         return sorted(
-            executor.map(get_generation_info, get_generations(profile)),
+            executor.map(
+                get_generation_info,
+                get_generations(profile=profile, elevate=elevate),
+            ),
             key=lambda x: x["generation"],
             reverse=True,
         )
@@ -639,9 +613,7 @@ def rollback_temporary_profile(
     elevate: Elevator,
 ) -> Path | None:
     "Rollback a temporary Nix profile, like one created by `nixos-rebuild test`."
-    generations = get_generations_from_nix_env(
-        profile, target_host=target_host, elevate=elevate
-    )
+    generations = get_generations(profile, target_host=target_host, elevate=elevate)
     previous_gen_id = None
     for generation in generations:
         if not generation.current:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 2b1b3280e67e..21f3231d807b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -374,7 +374,7 @@ def list_generations(
     args: argparse.Namespace,
     profile: Profile,
 ) -> None:
-    generations = nix.list_generations(profile)
+    generations = nix.list_generations(profile=profile, elevate=args.elevator)
     if args.json:
         print(json.dumps(generations, indent=2))
     else:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 70ef43b44c9c..f40bbc8d868c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -5,7 +5,7 @@ import uuid
 from pathlib import Path
 from subprocess import PIPE, CalledProcessError, CompletedProcess
 from typing import Any
-from unittest.mock import ANY, Mock, call, patch
+from unittest.mock import Mock, call, patch
 
 import pytest
 from pytest import MonkeyPatch
@@ -476,48 +476,6 @@ def test_get_nixpkgs_rev(tmpdir: Path) -> None:
 
 
 def test_get_generations(tmp_path: Path) -> None:
-    nixos_path = tmp_path / "nixos-system"
-    nixos_path.mkdir()
-
-    (tmp_path / "system").symlink_to(tmp_path / "system-2-link")
-    # In the "wrong" order on purpose to make sure we are sorting the results
-    (tmp_path / "system-1-link").symlink_to(nixos_path)
-    (tmp_path / "system-3-link").symlink_to(nixos_path)
-    (tmp_path / "system-2-link").symlink_to(nixos_path)
-
-    # An alternate profile; this shouldn't appear.
-    (tmp_path / "custom").symlink_to(tmp_path / "custom-1-link")
-    (tmp_path / "custom-1-link").symlink_to(nixos_path)
-
-    assert n.get_generations(m.Profile("system", tmp_path / "system")) == [
-        m.Generation(id=1, current=False, timestamp=ANY),
-        m.Generation(id=2, current=True, timestamp=ANY),
-        m.Generation(id=3, current=False, timestamp=ANY),
-    ]
-
-
-def test_get_generations_with_profile(tmp_path: Path) -> None:
-    nixos_path = tmp_path / "nixos-system"
-    nixos_path.mkdir()
-
-    (tmp_path / "custom").symlink_to(tmp_path / "custom-2-link")
-    # In the "wrong" order on purpose to make sure we are sorting the results
-    (tmp_path / "custom-1-link").symlink_to(nixos_path)
-    (tmp_path / "custom-3-link").symlink_to(nixos_path)
-    (tmp_path / "custom-2-link").symlink_to(nixos_path)
-
-    # An alternate profile; none of these should appear.
-    (tmp_path / "system").symlink_to(tmp_path / "system-1-link")
-    (tmp_path / "system-1-link").symlink_to(nixos_path)
-
-    assert n.get_generations(m.Profile("custom", tmp_path / "custom")) == [
-        m.Generation(id=1, current=False, timestamp=ANY),
-        m.Generation(id=2, current=True, timestamp=ANY),
-        m.Generation(id=3, current=False, timestamp=ANY),
-    ]
-
-
-def test_get_generations_from_nix_env(tmp_path: Path) -> None:
     path = tmp_path / "test"
     path.touch()
     return_value = CompletedProcess(
@@ -533,7 +491,7 @@ def test_get_generations_from_nix_env(tmp_path: Path) -> None:
     with patch(
         get_qualified_name(n.run_wrapper, n), autospec=True, return_value=return_value
     ) as mock_run:
-        assert n.get_generations_from_nix_env(m.Profile("system", path)) == [
+        assert n.get_generations(m.Profile("system", path)) == [
             m.Generation(id=2082, current=False, timestamp="2024-11-07 22:58:56"),
             m.Generation(id=2083, current=False, timestamp="2024-11-07 22:59:41"),
             m.Generation(id=2084, current=True, timestamp="2024-11-07 23:54:17"),
@@ -549,9 +507,7 @@ def test_get_generations_from_nix_env(tmp_path: Path) -> None:
     with patch(
         get_qualified_name(n.run_wrapper, n), autospec=True, return_value=return_value
     ) as mock_run:
-        assert n.get_generations_from_nix_env(
-            m.Profile("system", path), remote, SUDO
-        ) == [
+        assert n.get_generations(m.Profile("system", path), remote, SUDO) == [
             m.Generation(id=2082, current=False, timestamp="2024-11-07 22:58:56"),
             m.Generation(id=2083, current=False, timestamp="2024-11-07 22:59:41"),
             m.Generation(id=2084, current=True, timestamp="2024-11-07 23:54:17"),
@@ -645,7 +601,10 @@ def test_list_generations(
 
     # error calling nixos-version
     mock_run.side_effect = CalledProcessError(returncode=1, cmd=[])
-    assert n.list_generations(m.Profile("system", tmp_path)) == [
+    assert n.list_generations(
+        profile=m.Profile("system", tmp_path),
+        elevate=e.NO_ELEVATOR,
+    ) == [
         {
             "configurationRevision": "Unknown",
             "current": True,
