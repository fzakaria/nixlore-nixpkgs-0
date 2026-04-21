From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: refactor test_upgrade_channels
Date: Tue, 21 Apr 2026 18:11:48 +0000
Message-ID: <512154.patch.4cec3122850f@nixpkgs.nixlore.dev>
In-Reply-To: <512154@nixpkgs.nixlore.dev>
References: <512154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512154/commits/4cec3122850f3aa592b04648c1088268bc6144a6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  8 ++-
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 67 +++++++++++--------
 2 files changed, 45 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index c825320eae74..c6b5b4d63c45 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -726,7 +726,11 @@ def switch_to_configuration(
     )
 
 
-def upgrade_channels(all_channels: bool = False, sudo: bool = False) -> None:
+def upgrade_channels(
+    all_channels: bool = False,
+    sudo: bool = False,
+    channels_dir: Path = Path("/nix/var/nix/profiles/per-user/root/channels/"),
+) -> None:
     """Upgrade channels for classic Nix.
 
     It will either upgrade just the `nixos` channel (including any channel
@@ -739,7 +743,7 @@ def upgrade_channels(all_channels: bool = False, sudo: bool = False) -> None:
         )
 
     channel_updated = False
-    for channel_path in Path("/nix/var/nix/profiles/per-user/root/channels/").glob("*"):
+    for channel_path in channels_dir.glob("*"):
         if channel_path.is_dir() and (
             all_channels
             or channel_path.name == "nixos"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 8fb4d5ef166e..bccb2f196970 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -882,50 +882,61 @@ def test_switch_to_configuration_with_systemd_run(
     )
 
 
-@patch(
-    "pathlib.Path.glob",
-    autospec=True,
-    return_value=[
-        Path("/nix/var/nix/profiles/per-user/root/channels/nixos"),
-        Path("/nix/var/nix/profiles/per-user/root/channels/nixos-hardware"),
-        Path("/nix/var/nix/profiles/per-user/root/channels/home-manager"),
-    ],
-)
-@patch("pathlib.Path.is_dir", autospec=True, return_value=True)
-@patch("pathlib.Path.exists", autospec=True, return_value=False)
 @patch("os.geteuid", autospec=True, return_value=1000)
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
-def test_upgrade_channels(
-    mock_run: Mock,
-    mock_geteuid: Mock,
-    mock_exists: Mock,
-    mock_is_dir: Mock,
-    mock_glob: Mock,
-) -> None:
+def test_upgrade_channels(mock_run: Mock, mock_geteuid: Mock, tmpdir: Path) -> None:
+    tmp_path = Path(tmpdir)
+
     with pytest.raises(m.NixOSRebuildError) as e:
-        n.upgrade_channels(all_channels=False, sudo=False)
+        n.upgrade_channels(all_channels=False, sudo=False, channels_dir=tmp_path)
     assert str(e.value) == (
         "error: if you pass the '--upgrade' or '--upgrade-all' flag, you must "
         "also pass '--sudo' or run the command as root (e.g., with sudo)"
     )
 
-    n.upgrade_channels(all_channels=False, sudo=True)
-    mock_run.assert_called_once_with(
-        ["nix-channel", "--update", "nixos"], check=False, sudo=True
+    (tmp_path / "nixos").mkdir()
+    (tmp_path / "nixos-hardware").mkdir()
+    (tmp_path / "nixos-hardware" / ".update-on-nixos-rebuild").touch()
+    (tmp_path / "home-manager").mkdir()
+
+    # should work because we are passing sudo=True even with os.geteuid == 1000
+    n.upgrade_channels(all_channels=False, sudo=True, channels_dir=tmp_path)
+    mock_run.assert_has_calls(
+        [
+            call(
+                ["nix-channel", "--update", "nixos-hardware"],
+                check=False,
+                sudo=True,
+            ),
+            call(
+                ["nix-channel", "--update", "nixos"],
+                check=False,
+                sudo=True,
+            ),
+        ]
     )
+    mock_run.reset_mock()
 
     # root check
     mock_geteuid.return_value = 0
-    # (channel_path / ".update-on-nixos-rebuild").exists()
-    mock_exists.return_value = True
 
-    n.upgrade_channels(all_channels=True, sudo=False)
+    n.upgrade_channels(all_channels=True, sudo=False, channels_dir=tmp_path)
     mock_run.assert_has_calls(
         [
-            call(["nix-channel", "--update", "nixos"], check=False, sudo=False),
             call(
-                ["nix-channel", "--update", "nixos-hardware"], check=False, sudo=False
+                ["nix-channel", "--update", "home-manager"],
+                check=False,
+                sudo=False,
+            ),
+            call(
+                ["nix-channel", "--update", "nixos-hardware"],
+                check=False,
+                sudo=False,
+            ),
+            call(
+                ["nix-channel", "--update", "nixos"],
+                check=False,
+                sudo=False,
             ),
-            call(["nix-channel", "--update", "home-manager"], check=False, sudo=False),
         ]
     )
