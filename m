From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] nixos-rebuild-ng: check if .git exists in nixpkgs directory before parsing rev
Date: Sat, 06 Dec 2025 00:07:14 +0000
Message-ID: <468267.patch.8b008c2534e7@nixpkgs.nixlore.dev>
In-Reply-To: <468267@nixpkgs.nixlore.dev>
References: <468267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468267/commits/8b008c2534e7c739e16716b4d72851e1631607fd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should matches more closely the behavior of legacy `nixos-rebuild`.

Should fix this issue reported in Discourse:
https://discourse.nixos.org/t/nixos-25-11-released/72711/7.

(cherry picked from commit eee57cfa5192436e32aa6cbde020cdf4cff96ca2)
---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  3 +++
 .../nixos-rebuild-ng/src/tests/test_main.py   |  4 +--
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 27 ++++++-------------
 3 files changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 580172b3dac1..cf3f1eefc891 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -382,6 +382,9 @@ def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
     if not nixpkgs_path:
         return None
 
+    if not (nixpkgs_path / ".git").exists():
+        return None
+
     try:
         # Get current revision
         r = run_wrapper(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 4c5f67196234..cb7c87ad74f3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -141,7 +141,7 @@ def test_parse_args() -> None:
 @patch("subprocess.run", autospec=True)
 def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
-    nixpkgs_path.mkdir()
+    (nixpkgs_path / ".git").mkdir(parents=True)
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -932,7 +932,7 @@ def test_execute_nix_switch_flake_build_host(
 @patch("subprocess.run", autospec=True)
 def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
-    nixpkgs_path.touch()
+    (nixpkgs_path / ".git").mkdir(parents=True)
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
         if args[0] == "nix-instantiate":
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 20bba2e83818..c4b37bf0c32f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -345,7 +345,7 @@ def test_get_build_image_variants(mock_run: Mock, tmp_path: Path) -> None:
         stdout=PIPE,
     )
 
-    build_attr = m.BuildAttr(Path(tmp_path), "preAttr")
+    build_attr = m.BuildAttr(tmp_path, "preAttr")
     assert n.get_build_image_variants(build_attr, {"inst_flag": True}) == {
         "azure": "nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd",
         "vmware": "nixos-image-vmware-25.05.20250102.6df2492-x86_64-linux.vmdk",
@@ -404,31 +404,20 @@ def test_get_build_image_variants_flake(mock_run: Mock) -> None:
     )
 
 
-def test_get_nixpkgs_rev() -> None:
+def test_get_nixpkgs_rev(tmpdir: Path) -> None:
     assert n.get_nixpkgs_rev(None) is None
+    assert n.get_nixpkgs_rev(tmpdir) is None
 
-    path = Path("/path/to/nix")
-
-    with patch(
-        get_qualified_name(n.run_wrapper, n),
-        autospec=True,
-        side_effect=[CompletedProcess([], 0, "")],
-    ) as mock_run:
-        assert n.get_nixpkgs_rev(path) is None
-        mock_run.assert_called_with(
-            ["git", "-C", path, "rev-parse", "--short", "HEAD"],
-            check=False,
-            capture_output=True,
-        )
+    (tmpdir / ".git").mkdir()
 
     expected_calls = [
         call(
-            ["git", "-C", path, "rev-parse", "--short", "HEAD"],
+            ["git", "-C", tmpdir, "rev-parse", "--short", "HEAD"],
             check=False,
             capture_output=True,
         ),
         call(
-            ["git", "-C", path, "diff", "--quiet"],
+            ["git", "-C", tmpdir, "diff", "--quiet"],
             check=False,
         ),
     ]
@@ -441,7 +430,7 @@ def test_get_nixpkgs_rev() -> None:
             CompletedProcess([], returncode=0),
         ],
     ) as mock_run:
-        assert n.get_nixpkgs_rev(path) == ".git.0f7c82403fd6"
+        assert n.get_nixpkgs_rev(tmpdir) == ".git.0f7c82403fd6"
         mock_run.assert_has_calls(expected_calls)
 
     with patch(
@@ -452,7 +441,7 @@ def test_get_nixpkgs_rev() -> None:
             CompletedProcess([], returncode=1),
         ],
     ) as mock_run:
-        assert n.get_nixpkgs_rev(path) == ".git.0f7c82403fd6M"
+        assert n.get_nixpkgs_rev(tmpdir) == ".git.0f7c82403fd6M"
         mock_run.assert_has_calls(expected_calls)
 
 
