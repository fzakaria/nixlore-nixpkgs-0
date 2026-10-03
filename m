From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: replace assert_has_calls with plain pytest asserts
Date: Sat, 03 Oct 2026 21:49:56 +0000
Message-ID: <569973.patch.f393260b36bc@nixpkgs.nixlore.dev>
In-Reply-To: <569973@nixpkgs.nixlore.dev>
References: <569973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569973/commits/f393260b36bcf3c3637454e2d060375099b6ec9d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`assert_has_calls` allows missing calls for the mock to not be declared.
To workaround this we also asserted the `call_count`, but this was not
enough and we ended up missing some mock assertions.

This PR replaces any `assert_has_calls` with a plain pytest `assert`,
that ensures both the number of calls and the actual calls. This way we
won't miss calls in the mocks anymore.

The only remaining usages of `assert_has_calls` is cases where we need
to use `any_order=True`, that is difficult to replace correctly with a
plain `assert`.
---
 .../nixos-rebuild-ng/src/tests/test_main.py   | 2058 ++++++++---------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py |  215 +-
 .../src/tests/test_services.py                |   16 +-
 3 files changed, 1122 insertions(+), 1167 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index c8f70d9cf1e1..91c3bf93c729 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -236,89 +236,86 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
 
     nr.execute(["nixos-rebuild", "boot", "--no-flake", "-vvv", "--no-reexec"])
 
-    assert mock_run.call_count == 9
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-instantiate", "--find-file", "nixpkgs", "-vvv"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["git", "-C", nixpkgs_path, "rev-parse", "--short", "HEAD"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["git", "-C", nixpkgs_path, "diff", "--quiet"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-build",
-                    "<nixos-system>",
-                    "--attr",
-                    "config.system.build.toplevel",
-                    "--no-out-link",
-                    "-vvv",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-env",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system"),
-                    "--set",
-                    config_path,
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["systemd-run", "--version"],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--wait",
-                    "--verbose",
-                    "--output=cat",
-                    config_path / "bin/switch-to-configuration",
-                    "boot",
-                ],
-                check=True,
-                stdout=ANY,
-                **(
-                    DEFAULT_RUN_KWARGS
-                    | {
-                        "env": {
-                            "NIXOS_INSTALL_BOOTLOADER": "0",
-                        }
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-instantiate", "--find-file", "nixpkgs", "-vvv"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["git", "-C", nixpkgs_path, "rev-parse", "--short", "HEAD"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["git", "-C", nixpkgs_path, "diff", "--quiet"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-build",
+                "<nixos-system>",
+                "--attr",
+                "config.system.build.toplevel",
+                "--no-out-link",
+                "-vvv",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-env",
+                "-p",
+                Path("/nix/var/nix/profiles/system"),
+                "--set",
+                config_path,
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["systemd-run", "--version"],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--wait",
+                "--verbose",
+                "--output=cat",
+                config_path / "bin/switch-to-configuration",
+                "boot",
+            ],
+            check=True,
+            stdout=ANY,
+            **(
+                DEFAULT_RUN_KWARGS
+                | {
+                    "env": {
+                        "NIXOS_INSTALL_BOOTLOADER": "0",
                     }
-                ),
+                }
             ),
-        ]
-    )
+        ),
+    ]
 
 
 # https://github.com/NixOS/nixpkgs/issues/437872
@@ -343,31 +340,28 @@ def test_execute_nix_build(mock_run: Mock, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 2
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "build",
-                    "--print-out-paths",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
-                    "--no-link",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "build",
+                "--print-out-paths",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
+                "--no-link",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(os.environ, {}, clear=True)
@@ -399,32 +393,29 @@ def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 2
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-build",
-                    "<nixpkgs/nixos>",
-                    "--attr",
-                    "config.system.build.vm",
-                    "--include",
-                    "nixos-config=./configuration.nix",
-                    "--include",
-                    "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-build",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "config.system.build.vm",
+                "--include",
+                "nixos-config=./configuration.nix",
+                "--include",
+                "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(os.environ, {}, clear=True)
@@ -456,28 +447,25 @@ def test_execute_nix_build_vm_with_bootloader_and_specialisation(
         ]
     )
 
-    assert mock_run.call_count == 2
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-build",
-                    "<nixpkgs/nixos>",
-                    "--attr",
-                    "config.specialisation.custom-specialisation.configuration.system.build.vmWithBootLoader",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-build",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "config.specialisation.custom-specialisation.configuration.system.build.vmWithBootLoader",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(os.environ, {}, clear=True)
@@ -513,58 +501,55 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 4
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "eval",
-                    "--json",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.images',
-                    "--apply",
-                    "builtins.attrNames",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "build",
-                    "--print-out-paths",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure',
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "eval",
-                    "--json",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure.passthru.filePath',
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "eval",
+                "--json",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.images',
+                "--apply",
+                "builtins.attrNames",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "build",
+                "--print-out-paths",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure',
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "eval",
+                "--json",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure.passthru.filePath',
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(
@@ -606,73 +591,70 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 6
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "build",
-                    "--print-out-paths",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
-                    "--no-link",
-                    "-v",
-                    "--option",
-                    "narinfo-cache-negative-ttl",
-                    "1200",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "sudo",
-                    "nix-env",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system"),
-                    "--set",
-                    config_path,
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["systemd-run", "--version"],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "sudo",
-                    "env",
-                    "-i",
-                    "NIXOS_INSTALL_BOOTLOADER=1",
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--pipe",
-                    config_path / "bin/switch-to-configuration",
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "build",
+                "--print-out-paths",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
+                "--no-link",
+                "-v",
+                "--option",
+                "narinfo-cache-negative-ttl",
+                "1200",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "sudo",
+                "nix-env",
+                "-p",
+                Path("/nix/var/nix/profiles/system"),
+                "--set",
+                config_path,
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["systemd-run", "--version"],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "sudo",
+                "env",
+                "-i",
+                "NIXOS_INSTALL_BOOTLOADER=1",
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--pipe",
+                config_path / "bin/switch-to-configuration",
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(
@@ -734,234 +716,231 @@ def test_execute_nix_switch_build_target_host_custom_profile(
         ]
     )
 
-    assert mock_run.call_count == 14
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-instantiate",
-                    "--find-file",
-                    "nixpkgs",
-                    "--include",
-                    "nixos-config=./configuration.nix",
-                    "--include",
-                    "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
-                ],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-instantiate",
-                    "<nixpkgs/nixos>",
-                    "--attr",
-                    "config.system.build.toplevel",
-                    "--add-root",
-                    nr.tmpdir.TMPDIR_PATH / "00000000000000000000000000000000",
-                    "--include",
-                    "nixos-config=./configuration.nix",
-                    "--include",
-                    "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-copy-closure", "--to", "user@build-host", config_path],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@build-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "mktemp",
-                    "-d",
-                    "-t",
-                    "nixos-rebuild.XXXXX",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@build-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "nix-store",
-                    "--realise",
-                    str(config_path),
-                    "--add-root",
-                    "/tmp/tmpdir/00000000000000000000000000000000",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@build-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "readlink",
-                    "-f",
-                    "/tmp/tmpdir/config",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@build-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "rm",
-                    "-rf",
-                    "/tmp/tmpdir",
-                ],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "copy",
-                    "--from",
-                    "ssh://user@build-host",
-                    "--to",
-                    "ssh://user@target-host",
-                    config_path,
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@target-host",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "mkdir",
-                    "-p",
-                    "/nix/var/nix/profiles/system-profiles",
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@target-host",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "nix-env",
-                    "-p",
-                    "/nix/var/nix/profiles/system-profiles/custom-profile",
-                    "--set",
-                    str(config_path),
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@target-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "test",
-                    "-d",
-                    "/run/systemd/system",
-                ],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@target-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "systemd-run",
-                    "--version",
-                ],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@target-host",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
-                    "sh",
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--pipe",
-                    str(config_path / "bin/switch-to-configuration"),
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-instantiate",
+                "--find-file",
+                "nixpkgs",
+                "--include",
+                "nixos-config=./configuration.nix",
+                "--include",
+                "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
+            ],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-instantiate",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "config.system.build.toplevel",
+                "--add-root",
+                nr.tmpdir.TMPDIR_PATH / "00000000000000000000000000000000",
+                "--include",
+                "nixos-config=./configuration.nix",
+                "--include",
+                "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-copy-closure", "--to", "user@build-host", config_path],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@build-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "mktemp",
+                "-d",
+                "-t",
+                "nixos-rebuild.XXXXX",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@build-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "nix-store",
+                "--realise",
+                str(config_path),
+                "--add-root",
+                "/tmp/tmpdir/00000000000000000000000000000000",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@build-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "readlink",
+                "-f",
+                "/tmp/tmpdir/config",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@build-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "rm",
+                "-rf",
+                "/tmp/tmpdir",
+            ],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "copy",
+                "--from",
+                "ssh://user@build-host",
+                "--to",
+                "ssh://user@target-host",
+                config_path,
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@target-host",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "mkdir",
+                "-p",
+                "/nix/var/nix/profiles/system-profiles",
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@target-host",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "nix-env",
+                "-p",
+                "/nix/var/nix/profiles/system-profiles/custom-profile",
+                "--set",
+                str(config_path),
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@target-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "test",
+                "-d",
+                "/run/systemd/system",
+            ],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@target-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "systemd-run",
+                "--version",
+            ],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@target-host",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
+                "sh",
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--pipe",
+                str(config_path / "bin/switch-to-configuration"),
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(
@@ -1004,110 +983,107 @@ def test_execute_nix_switch_flake_target_host(
         ]
     )
 
-    assert mock_run.call_count == 7
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "build",
-                    "--print-out-paths",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
-                    "--no-link",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-copy-closure", "--to", "user@localhost", config_path],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@localhost",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "nix-env",
-                    "-p",
-                    "/nix/var/nix/profiles/system",
-                    "--set",
-                    str(config_path),
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@localhost",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "test",
-                    "-d",
-                    "/run/systemd/system",
-                ],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@localhost",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "systemd-run",
-                    "--version",
-                ],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@localhost",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
-                    "sh",
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--pipe",
-                    str(config_path / "bin/switch-to-configuration"),
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "build",
+                "--print-out-paths",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
+                "--no-link",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-copy-closure", "--to", "user@localhost", config_path],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@localhost",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "nix-env",
+                "-p",
+                "/nix/var/nix/profiles/system",
+                "--set",
+                str(config_path),
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@localhost",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "test",
+                "-d",
+                "/run/systemd/system",
+            ],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@localhost",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "systemd-run",
+                "--version",
+            ],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@localhost",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
+                "sh",
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--pipe",
+                str(config_path / "bin/switch-to-configuration"),
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(
@@ -1151,100 +1127,97 @@ def test_execute_nix_switch_flake_build_host(
         ]
     )
 
-    assert mock_run.call_count == 9
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "eval",
-                    "--raw",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel.drvPath',
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-copy-closure", "--to", "user@localhost", config_path],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@localhost",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "nix",
-                    "--extra-experimental-features",
-                    "'nix-command flakes'",
-                    "build",
-                    f"'{config_path}^*'",
-                    "--print-out-paths",
-                    "--no-link",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-copy-closure",
-                    "--from",
-                    "user@localhost",
-                    config_path,
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-env",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system"),
-                    "--set",
-                    config_path,
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["systemd-run", "--version"],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--pipe",
-                    config_path / "bin/switch-to-configuration",
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "eval",
+                "--raw",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel.drvPath',
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-copy-closure", "--to", "user@localhost", config_path],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@localhost",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "nix",
+                "--extra-experimental-features",
+                "'nix-command flakes'",
+                "build",
+                f"'{config_path}^*'",
+                "--print-out-paths",
+                "--no-link",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-copy-closure",
+                "--from",
+                "user@localhost",
+                config_path,
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-env",
+                "-p",
+                Path("/nix/var/nix/profiles/system"),
+                "--set",
+                config_path,
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["systemd-run", "--version"],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--pipe",
+                config_path / "bin/switch-to-configuration",
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch("subprocess.run", autospec=True)
@@ -1277,60 +1250,57 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
         ]
     )
 
-    assert mock_run.call_count == 6
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-instantiate", "--find-file", "nixpkgs"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "git",
-                    "-C",
-                    nixpkgs_path,
-                    "rev-parse",
-                    "--short",
-                    "HEAD",
-                ],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-env",
-                    "--rollback",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system"),
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    Path("/nix/var/nix/profiles/system/bin/switch-to-configuration"),
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-instantiate", "--find-file", "nixpkgs"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "git",
+                "-C",
+                nixpkgs_path,
+                "rev-parse",
+                "--short",
+                "HEAD",
+            ],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-env",
+                "--rollback",
+                "-p",
+                Path("/nix/var/nix/profiles/system"),
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                Path("/nix/var/nix/profiles/system/bin/switch-to-configuration"),
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch("subprocess.run", autospec=True)
@@ -1346,28 +1316,25 @@ def test_execute_build(mock_run: Mock, tmp_path: Path) -> None:
 
     nr.execute(["nixos-rebuild", "build", "--no-flake", "--no-reexec"])
 
-    assert mock_run.call_count == 2
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-build",
-                    "<nixpkgs/nixos>",
-                    "--attr",
-                    "config.system.build.toplevel",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-build",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "config.system.build.toplevel",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch("subprocess.run", autospec=True)
@@ -1397,57 +1364,54 @@ def test_execute_build_dry_run_build_and_target_remote(
         ]
     )
 
-    assert mock_run.call_count == 4
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "eval",
-                    "--raw",
-                    '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel.drvPath',
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-copy-closure", "--to", "user@build-host", config_path],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@build-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "nix",
-                    "--extra-experimental-features",
-                    "'nix-command flakes'",
-                    "build",
-                    f"'{config_path}^*'",
-                    "--print-out-paths",
-                    "--dry-run",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "eval",
+                "--raw",
+                '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel.drvPath',
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-copy-closure", "--to", "user@build-host", config_path],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@build-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "nix",
+                "--extra-experimental-features",
+                "'nix-command flakes'",
+                "build",
+                f"'{config_path}^*'",
+                "--print-out-paths",
+                "--dry-run",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch("subprocess.run", autospec=True)
@@ -1469,42 +1433,39 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
         ["nixos-rebuild", "test", "--flake", "github:user/repo#hostname", "--no-reexec"]
     )
 
-    assert mock_run.call_count == 4
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "build",
-                    "--print-out-paths",
-                    'github:user/repo#nixosConfigurations."hostname".config.system.build.toplevel',
-                    "--no-link",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [config_path / "bin/switch-to-configuration", "test"],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "build",
+                "--print-out-paths",
+                'github:user/repo#nixosConfigurations."hostname".config.system.build.toplevel',
+                "--no-link",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [config_path / "bin/switch-to-configuration", "test"],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch("subprocess.run", autospec=True)
@@ -1539,38 +1500,41 @@ def test_execute_test_rollback(
         ["nixos-rebuild", "test", "--rollback", "--profile-name", "foo", "--no-reexec"]
     )
 
-    assert mock_run.call_count == 4
-    mock_run.assert_has_calls(
-        [
-            call(
-                [
-                    "nix-env",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system-profiles/foo"),
-                    "--list-generations",
-                ],
-                check=True,
-                stdout=PIPE,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    Path(
-                        "/nix/var/nix/profiles/system-profiles/foo-2083-link/bin/switch-to-configuration"
-                    ),
-                    "test",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-env",
+                "-p",
+                Path("/nix/var/nix/profiles/system-profiles/foo"),
+                "--list-generations",
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                Path(
+                    "/nix/var/nix/profiles/system-profiles/foo-2083-link/bin/switch-to-configuration"
+                ),
+                "test",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 
 @patch.dict(
@@ -1596,57 +1560,54 @@ def test_execute_switch_store_path(mock_run: Mock, tmp_path: Path) -> None:
     )
 
     # --store-path skips build and write_version_suffix, so only activation calls
-    assert mock_run.call_count == 5
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                capture_output=True,
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "nix-env",
-                    "-p",
-                    Path("/nix/var/nix/profiles/system"),
-                    "--set",
-                    config_path,
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["test", "-d", "/run/systemd/system"],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["systemd-run", "--version"],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--pipe",
-                    config_path / "bin/switch-to-configuration",
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **(
-                    DEFAULT_RUN_KWARGS
-                    | {
-                        "env": {
-                            "NIXOS_INSTALL_BOOTLOADER": "0",
-                        }
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            capture_output=True,
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-env",
+                "-p",
+                Path("/nix/var/nix/profiles/system"),
+                "--set",
+                config_path,
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["test", "-d", "/run/systemd/system"],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["systemd-run", "--version"],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--pipe",
+                config_path / "bin/switch-to-configuration",
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **(
+                DEFAULT_RUN_KWARGS
+                | {
+                    "env": {
+                        "NIXOS_INSTALL_BOOTLOADER": "0",
                     }
-                ),
+                }
             ),
-        ]
-    )
+        ),
+    ]
 
 
 @patch.dict(os.environ, {}, clear=True)
@@ -1676,110 +1637,107 @@ def test_execute_switch_store_path_target_host(
     )
 
     # --store-path skips build and write_version_suffix, so only copy/activation calls
-    assert mock_run.call_count == 7
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["nix-instantiate", "--find-file", "nixos-system"],
-                check=False,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                ["nix-copy-closure", "--to", "user@remote-host", config_path],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@remote-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "test",
-                    "-f",
-                    str(config_path / "nixos-version"),
-                ],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@remote-host",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "nix-env",
-                    "-p",
-                    "/nix/var/nix/profiles/system",
-                    "--set",
-                    str(config_path),
-                ],
-                check=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@remote-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "test",
-                    "-d",
-                    "/run/systemd/system",
-                ],
-                check=False,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@remote-host",
-                    "--",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
-                    "sh",
-                    "systemd-run",
-                    "--version",
-                ],
-                check=True,
-                capture_output=True,
-                **DEFAULT_RUN_KWARGS,
-            ),
-            call(
-                [
-                    "ssh",
-                    *nr.process.SSH_DEFAULT_OPTS,
-                    "user@remote-host",
-                    "--",
-                    "sudo",
-                    "/bin/sh",
-                    "-c",
-                    """'exec /usr/bin/env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
-                    "sh",
-                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
-                    "--pipe",
-                    str(config_path / "bin/switch-to-configuration"),
-                    "switch",
-                ],
-                check=True,
-                stdout=ANY,
-                **DEFAULT_RUN_KWARGS,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["nix-instantiate", "--find-file", "nixos-system"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["nix-copy-closure", "--to", "user@remote-host", config_path],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@remote-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "test",
+                "-f",
+                str(config_path / "nixos-version"),
+            ],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@remote-host",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "nix-env",
+                "-p",
+                "/nix/var/nix/profiles/system",
+                "--set",
+                str(config_path),
+            ],
+            check=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@remote-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "test",
+                "-d",
+                "/run/systemd/system",
+            ],
+            check=False,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@remote-host",
+                "--",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" "$@"'""",
+                "sh",
+                "systemd-run",
+                "--version",
+            ],
+            check=True,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "ssh",
+                *nr.process.SSH_DEFAULT_OPTS,
+                "user@remote-host",
+                "--",
+                "sudo",
+                "/bin/sh",
+                "-c",
+                """'exec /usr/bin/env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
+                "sh",
+                *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+                "--pipe",
+                str(config_path / "bin/switch-to-configuration"),
+                "switch",
+            ],
+            check=True,
+            stdout=ANY,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index fb6d2fcdcb69..fcad913e1b68 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -116,57 +116,55 @@ def test_build_remote(
         copy_flags={"copy": True},
     ) == Path("/path/to/config")
 
-    mock_run.assert_has_calls(
-        [
-            call(
-                [
-                    "nix-instantiate",
-                    "<nixpkgs/nixos>",
-                    "--attr",
-                    "preAttr.config.system.build.toplevel",
-                    "--add-root",
-                    n.tmpdir.TMPDIR_PATH / "00000000000000000000000000000001",
-                    "--inst",
-                ],
-                stdout=PIPE,
-            ),
-            call(
-                [
-                    "nix-copy-closure",
-                    "--copy",
-                    "--to",
-                    "user@host",
-                    Path("/path/to/file"),
-                ],
-                append_local_env={
-                    "NIX_SSHOPTS": " ".join(["--ssh opts", *p.SSH_DEFAULT_OPTS]),
-                },
-            ),
-            call(
-                ["mktemp", "-d", "-t", "nixos-rebuild.XXXXX"],
-                remote=build_host,
-                stdout=PIPE,
-            ),
-            call(
-                [
-                    "nix-store",
-                    "--realise",
-                    Path("/path/to/file"),
-                    "--add-root",
-                    Path("/tmp/tmpdir/00000000000000000000000000000002"),
-                    "--realise",
-                ],
-                remote=build_host,
-                stdout=PIPE,
-            ),
-            call(
-                ["readlink", "-f", "/tmp/tmpdir/config"],
-                remote=build_host,
-                stdout=PIPE,
-            ),
-            call(["rm", "-rf", Path("/tmp/tmpdir")], remote=build_host, check=False),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            [
+                "nix-instantiate",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "preAttr.config.system.build.toplevel",
+                "--add-root",
+                n.tmpdir.TMPDIR_PATH / "00000000000000000000000000000001",
+                "--inst",
+            ],
+            stdout=PIPE,
+        ),
+        call(
+            [
+                "nix-copy-closure",
+                "--copy",
+                "--to",
+                "user@host",
+                Path("/path/to/file"),
+            ],
+            append_local_env={
+                "NIX_SSHOPTS": " ".join(["--ssh opts", *p.SSH_DEFAULT_OPTS]),
+            },
+        ),
+        call(
+            ["mktemp", "-d", "-t", "nixos-rebuild.XXXXX"],
+            remote=build_host,
+            stdout=PIPE,
+        ),
+        call(
+            [
+                "nix-store",
+                "--realise",
+                Path("/path/to/file"),
+                "--add-root",
+                Path("/tmp/tmpdir/00000000000000000000000000000002"),
+                "--realise",
+            ],
+            remote=build_host,
+            stdout=PIPE,
+        ),
+        call(
+            ["readlink", "-f", "/tmp/tmpdir/config"],
+            remote=build_host,
+            stdout=PIPE,
+        ),
+        call(["rm", "-rf", Path("/tmp/tmpdir")], remote=build_host, check=False),
+    ]
 
 
 @patch(
@@ -192,47 +190,45 @@ def test_build_remote_flake(
         copy_flags={"copy": True},
         flake_build_flags={"build": True},
     ) == Path("/path/to/file")
-    mock_run.assert_has_calls(
-        [
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "eval",
-                    "--raw",
-                    '/flake.nix#nixosConfigurations."hostname".config.system.build.toplevel.drvPath',
-                    "--flake",
-                ],
-                stdout=PIPE,
-            ),
-            call(
-                [
-                    "nix-copy-closure",
-                    "--copy",
-                    "--to",
-                    "user@host",
-                    Path("/path/to/file"),
-                ],
-                append_local_env={
-                    "NIX_SSHOPTS": " ".join(["--ssh opts", *p.SSH_DEFAULT_OPTS]),
-                },
-            ),
-            call(
-                [
-                    "nix",
-                    "--extra-experimental-features",
-                    "nix-command flakes",
-                    "build",
-                    "/path/to/file^*",
-                    "--print-out-paths",
-                    "--build",
-                ],
-                remote=build_host,
-                stdout=PIPE,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "eval",
+                "--raw",
+                '/flake.nix#nixosConfigurations."hostname".config.system.build.toplevel.drvPath',
+                "--flake",
+            ],
+            stdout=PIPE,
+        ),
+        call(
+            [
+                "nix-copy-closure",
+                "--copy",
+                "--to",
+                "user@host",
+                Path("/path/to/file"),
+            ],
+            append_local_env={
+                "NIX_SSHOPTS": " ".join(["--ssh opts", *p.SSH_DEFAULT_OPTS]),
+            },
+        ),
+        call(
+            [
+                "nix",
+                "--extra-experimental-features",
+                "nix-command flakes",
+                "build",
+                "/path/to/file^*",
+                "--print-out-paths",
+                "--build",
+            ],
+            remote=build_host,
+            stdout=PIPE,
+        ),
+    ]
 
 
 def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
@@ -465,7 +461,7 @@ def test_get_nixpkgs_rev(tmpdir: Path) -> None:
         ],
     ) as mock_run:
         assert n.get_nixpkgs_rev(tmpdir) == ".git.0f7c82403fd6"
-        mock_run.assert_has_calls(expected_calls)
+        assert mock_run.mock_calls == expected_calls
 
     with patch(
         get_qualified_name(n.run_wrapper, n),
@@ -476,7 +472,7 @@ def test_get_nixpkgs_rev(tmpdir: Path) -> None:
         ],
     ) as mock_run:
         assert n.get_nixpkgs_rev(tmpdir) == ".git.0f7c82403fd6M"
-        mock_run.assert_has_calls(expected_calls)
+        assert mock_run.mock_calls == expected_calls
 
 
 def test_get_generations(tmp_path: Path) -> None:
@@ -821,20 +817,23 @@ def test_set_profile(mock_run: Mock) -> None:
         elevate=e.NO_ELEVATOR,
     )
 
-    mock_run.assert_has_calls(
-        [
-            call(
-                ["mkdir", "-p", profile_path.parent],
-                remote=target_host,
-                elevate=e.NO_ELEVATOR,
-            ),
-            call(
-                ["nix-env", "-p", profile_path, "--set", config_path],
-                remote=target_host,
-                elevate=e.NO_ELEVATOR,
-            ),
-        ]
-    )
+    assert mock_run.mock_calls == [
+        call(
+            ["test", "-f", Path("/path/to/config/nixos-version")],
+            remote=m.Remote(host="user@localhost", opts=[], store_type="ssh"),
+            check=False,
+        ),
+        call(
+            ["mkdir", "-p", profile_path.parent],
+            remote=target_host,
+            elevate=e.NO_ELEVATOR,
+        ),
+        call(
+            ["nix-env", "-p", profile_path, "--set", config_path],
+            remote=target_host,
+            elevate=e.NO_ELEVATOR,
+        ),
+    ]
 
     mock_run.reset_mock()
     mock_run.return_value = CompletedProcess([], 1)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 60ba1de9351b..2d158da1be70 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -77,15 +77,13 @@ def test_reexec(
     mock_build.return_value = Path("/path")
 
     s.reexec(argv, args, grouped_nix_args)
-    mock_build.assert_has_calls(
-        [
-            call(
-                s.NIXOS_REBUILD_ATTR,
-                n.models.BuildAttr(ANY, ANY),
-                {"build": True, "no_out_link": True},
-            )
-        ]
-    )
+    assert mock_build.mock_calls == [
+        call(
+            s.NIXOS_REBUILD_ATTR,
+            n.models.BuildAttr(ANY, ANY),
+            {"build": True, "no_out_link": True},
+        )
+    ]
     # do not exec if there is no new version
     mock_execve.assert_not_called()
 
