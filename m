From: "RockWolf" <git@rockwolf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: support `--specialisation` for `build-image`
Date: Sun, 11 Oct 2026 17:32:42 +0000
Message-ID: <572897.patch.70ce06d50bd4@nixpkgs.nixlore.dev>
In-Reply-To: <572897@nixpkgs.nixlore.dev>
References: <572897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572897/commits/70ce06d50bd4225c66e2aacd192270dfd382d6f4
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  16 +-
 .../src/nixos_rebuild/services.py             |  34 ++-
 .../nixos-rebuild-ng/src/tests/test_main.py   | 238 ++++++++++++++++++
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py |   6 +-
 .../src/tests/test_services.py                |  80 +++++-
 5 files changed, 353 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index e7782b545828..fdc41a27f902 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -286,6 +286,7 @@ def find_file(file: str, nix_flags: Args | None = None) -> Path | None:
 def get_build_image_name(
     build_attr: BuildAttr,
     image_variant: str,
+    specialisation: str | None,
     instantiate_flags: Args | None = None,
 ) -> str:
     path = (
@@ -305,7 +306,7 @@ def get_build_image_name(
               value = import {path};
               set = if builtins.isFunction value then value {{}} else value;
             in
-              set.{build_attr.to_attr("config.system.build.images", image_variant, "passthru", "filePath")}
+              set.{build_attr.to_attr(get_build_image_attr(specialisation), image_variant, "passthru", "filePath")}
             """),
             *dict_to_flags(instantiate_flags),
         ],
@@ -318,6 +319,7 @@ def get_build_image_name(
 def get_build_image_name_flake(
     flake: Flake,
     image_variant: str,
+    specialisation: str | None,
     eval_flags: Args | None = None,
 ) -> str:
     r = run_wrapper(
@@ -327,7 +329,7 @@ def get_build_image_name_flake(
             "eval",
             "--json",
             flake.to_attr(
-                "config.system.build.images", image_variant, "passthru", "filePath"
+                get_build_image_attr(specialisation), image_variant, "passthru", "filePath"
             ),
             *dict_to_flags(eval_flags),
         ],
@@ -339,6 +341,7 @@ def get_build_image_name_flake(
 
 def get_build_image_variants(
     build_attr: BuildAttr,
+    specialisation: str | None,
     instantiate_flags: Args | None = None,
 ) -> ImageVariants:
     path = (
@@ -358,7 +361,7 @@ def get_build_image_variants(
               value = import {path};
               set = if builtins.isFunction value then value {{}} else value;
             in
-              builtins.attrNames set.{build_attr.to_attr("config.system.build.images")}
+              builtins.attrNames set.{build_attr.to_attr(get_build_image_attr(specialisation))}
             """),
             *dict_to_flags(instantiate_flags),
         ],
@@ -370,6 +373,7 @@ def get_build_image_variants(
 
 def get_build_image_variants_flake(
     flake: Flake,
+    specialisation: str | None,
     eval_flags: Args | None = None,
 ) -> ImageVariants:
     r = run_wrapper(
@@ -378,7 +382,7 @@ def get_build_image_variants_flake(
             *FLAKE_FLAGS,
             "eval",
             "--json",
-            flake.to_attr("config.system.build.images"),
+            flake.to_attr(get_build_image_attr(specialisation)),
             "--apply",
             "builtins.attrNames",
             *dict_to_flags(eval_flags),
@@ -388,6 +392,10 @@ def get_build_image_variants_flake(
     j: ImageVariants = json.loads(r.stdout.strip())
     return j
 
+def get_build_image_attr(specialisation: str | None) -> str:
+    if specialisation:
+        return f"config.specialisation.{specialisation}.configuration.system.build.images"
+    return "config.system.build.images"
 
 def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
     """Get Nixpkgs path as a Git revision.
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 018705d3a03a..2b1b3280e67e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -96,20 +96,26 @@ def _get_system_attr(
     grouped_nix_args: GroupedNixArgs,
 ) -> str:
     match action:
-        case Action.BUILD_IMAGE if flake:
-            variants = nix.get_build_image_variants_flake(
-                flake,
-                eval_flags=grouped_nix_args.flake_eval_flags,
-            )
-            _validate_image_variant(args.image_variant, variants)
-            return f"config.system.build.images.{args.image_variant}"
-        case Action.BUILD_IMAGE if build_attr:
-            variants = nix.get_build_image_variants(
-                build_attr,
-                instantiate_flags=grouped_nix_args.common_flags,
-            )
+        case Action.BUILD_IMAGE:
+            variants: ImageVariants = {}
+            if flake:
+                variants = nix.get_build_image_variants_flake(
+                    flake,
+                    args.specialisation,
+                    eval_flags=grouped_nix_args.flake_eval_flags,
+                )
+            elif build_attr:
+                variants = nix.get_build_image_variants(
+                    build_attr,
+                    args.specialisation,
+                    instantiate_flags=grouped_nix_args.common_flags,
+                )
+            else:
+                raise NixOSRebuildError("failed to get image variants: both `flake` and `build_attr` are None")
+
             _validate_image_variant(args.image_variant, variants)
-            return f"config.system.build.images.{args.image_variant}"
+            return f"{nix.get_build_image_attr(args.specialisation)}.{args.image_variant}"
+
         case Action.BUILD_VM:
             if args.specialisation:
                 return f"config.specialisation.{args.specialisation}.configuration.system.build.vm"
@@ -261,12 +267,14 @@ def _activate_system(
                 image_name = nix.get_build_image_name_flake(
                     flake,
                     args.image_variant,
+                    args.specialisation,
                     eval_flags=grouped_nix_args.flake_eval_flags,
                 )
             else:
                 image_name = nix.get_build_image_name(
                     build_attr,
                     args.image_variant,
+                    args.specialisation,
                     instantiate_flags=grouped_nix_args.common_flags,
                 )
             disk_path = path_to_config / image_name
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 91c3bf93c729..403dca07c585 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -467,6 +467,159 @@ def test_execute_nix_build_vm_with_bootloader_and_specialisation(
         ),
     ]
 
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
+    config_path = tmp_path / "test"
+    config_path.touch()
+
+    def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
+        if args[0] == "nix-instantiate" and "--eval" in args:
+            return CompletedProcess(
+                [],
+                0,
+                '"nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd"',
+            )
+        elif args[0] == "nix-build":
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
+            "build-image",
+            "--image-variant",
+            "azure",
+            "--no-flake",
+        ]
+    )
+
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
+                "--eval",
+                "--strict",
+                "--json",
+                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  builtins.attrNames set.config.system.build.images\n"
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-build",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "config.system.build.images.azure"
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "--json",
+                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  set.config.system.build.images.azure.passthru.filePath\n"
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
+
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+def test_execute_nix_build_image_and_specialisation(mock_run: Mock, tmp_path: Path) -> None:
+    config_path = tmp_path / "test"
+    config_path.touch()
+
+    def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
+        if args[0] == "nix-instantiate" and "--eval" in args:
+            return CompletedProcess(
+                [],
+                0,
+                '"nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd"',
+            )
+        elif args[0] == "nix-build":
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
+            "build-image",
+            "--image-variant",
+            "azure",
+            "--no-flake",
+            "--specialisation",
+            "custom-specialisation",
+        ]
+    )
+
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
+                "--eval",
+                "--strict",
+                "--json",
+                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  builtins.attrNames set.config.specialisation.custom-specialisation.configuration.system.build.images\n"
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-build",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "config.specialisation.custom-specialisation.configuration.system.build.images.azure"
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "--json",
+                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  set.config.specialisation.custom-specialisation.configuration.system.build.images.azure.passthru.filePath\n"
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
 
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
@@ -551,6 +704,91 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
         ),
     ]
 
+@patch.dict(os.environ, {}, clear=True)
+@patch("subprocess.run", autospec=True)
+def test_execute_nix_build_image_flake_and_specialisation(mock_run: Mock, tmp_path: Path) -> None:
+    config_path = tmp_path / "test"
+    config_path.touch()
+
+    def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
+        if args[0] == "nix" and "eval" in args:
+            return CompletedProcess(
+                [],
+                0,
+                '"nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd"',
+            )
+        elif args[0] == "nix":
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
+            "build-image",
+            "--image-variant",
+            "azure",
+            "--flake",
+            "/path/to/config#hostname",
+            "--specialisation",
+            "custom-specialisation",
+        ]
+    )
+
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
+                '/path/to/config#nixosConfigurations."hostname".config.specialisation.custom-specialisation.configuration.system.build.images',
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
+                '/path/to/config#nixosConfigurations."hostname".config.specialisation.custom-specialisation.configuration.system.build.images.azure',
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
+                '/path/to/config#nixosConfigurations."hostname".config.specialisation.custom-specialisation.configuration.system.build.images.azure.passthru.filePath',
+            ],
+            check=True,
+            stdout=PIPE,
+            **DEFAULT_RUN_KWARGS,
+        ),
+    ]
+
 
 @patch.dict(
     os.environ,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index fcad913e1b68..70ef43b44c9c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -351,7 +351,7 @@ def test_edit_flake(mock_run: Mock) -> None:
 )
 def test_get_build_image_variants(mock_run: Mock, tmp_path: Path) -> None:
     build_attr = m.BuildAttr("<nixpkgs/nixos>", None)
-    assert n.get_build_image_variants(build_attr) == {
+    assert n.get_build_image_variants(build_attr, None) == {
         "azure": "nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd",
         "vmware": "nixos-image-vmware-25.05.20250102.6df2492-x86_64-linux.vmdk",
     }
@@ -374,7 +374,7 @@ def test_get_build_image_variants(mock_run: Mock, tmp_path: Path) -> None:
     )
 
     build_attr = m.BuildAttr(tmp_path, "preAttr")
-    assert n.get_build_image_variants(build_attr, {"inst_flag": True}) == {
+    assert n.get_build_image_variants(build_attr, None, {"inst_flag": True}) == {
         "azure": "nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd",
         "vmware": "nixos-image-vmware-25.05.20250102.6df2492-x86_64-linux.vmdk",
     }
@@ -414,7 +414,7 @@ def test_get_build_image_variants(mock_run: Mock, tmp_path: Path) -> None:
 )
 def test_get_build_image_variants_flake(mock_run: Mock) -> None:
     flake = m.Flake("/flake.nix", "myAttr")
-    assert n.get_build_image_variants_flake(flake, {"eval_flag": True}) == {
+    assert n.get_build_image_variants_flake(flake, None, {"eval_flag": True}) == {
         "azure": "nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd",
         "vmware": "nixos-image-vmware-25.05.20250102.6df2492-x86_64-linux.vmdk",
     }
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 2d158da1be70..ac16ac3eb3bd 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -4,6 +4,7 @@ from pathlib import Path
 from subprocess import CompletedProcess
 from unittest.mock import ANY, Mock, call, patch
 
+import pytest
 from pytest import MonkeyPatch
 
 import nixos_rebuild as n
@@ -20,13 +21,13 @@ grouped_nix_args = n.models.GroupedNixArgs(
 )
 
 
-# TODO: add tests for Action.BUILD_IMAGE
 def test__get_system_attr() -> None:
     args = argparse.Namespace(specialisation=None)
     tests = {
         n.models.Action.BOOT: "config.system.build.toplevel",
         n.models.Action.BUILD_VM: "config.system.build.vm",
         n.models.Action.BUILD_VM_WITH_BOOTLOADER: "config.system.build.vmWithBootLoader",
+        # Action.BUILD_IMAGE is handled in the below test
     }
     for action, expected_system_attr in tests.items():
         assert (
@@ -45,6 +46,7 @@ def test__get_system_attr() -> None:
         n.models.Action.BOOT: "config.system.build.toplevel",
         n.models.Action.BUILD_VM: "config.specialisation.custom-specialisation.configuration.system.build.vm",
         n.models.Action.BUILD_VM_WITH_BOOTLOADER: "config.specialisation.custom-specialisation.configuration.system.build.vmWithBootLoader",
+        # Action.BUILD_IMAGE is handled in the below test
     }
     for action, expected_system_attr in tests.items():
         assert (
@@ -58,6 +60,82 @@ def test__get_system_attr() -> None:
             == expected_system_attr
         )
 
+@patch(
+    get_qualified_name(n.nix.run_wrapper, n.nix),
+    autospec=True,
+    return_value=CompletedProcess([], 0, stdout='["amazon","azure","cloudstack","digital-ocean","google-compute","hyperv","iso","iso-installer","kexec","kubevirt","linode","lxc","lxc-metadata","oci","openstack","openstack-zfs","proxmox","proxmox-lxc","qemu","qemu-efi","raw","raw-efi","sd-card","vagrant-virtualbox","virtualbox","vmware"]\n'),
+)
+def test__get_system_attr__build_image(
+    mock_run: Mock,
+    monkeypatch: MonkeyPatch,
+    tmpdir: Path,
+) -> None:
+    monkeypatch.chdir(tmpdir)
+
+    # both `flake` & `build_attr` None
+    args = argparse.Namespace(specialisation=None)
+    with pytest.raises(Exception) as e:
+        s._get_system_attr(
+            action=n.models.Action.BUILD_IMAGE,
+            args=args,
+            flake=None,
+            build_attr=None,
+            grouped_nix_args=grouped_nix_args,
+        )
+
+    # no specialisation
+    ## flake
+    args = argparse.Namespace(image_variant="iso", specialisation=None)
+    assert (
+        s._get_system_attr(
+            action=n.models.Action.BUILD_IMAGE,
+            args=args,
+            flake=n.models.Flake.parse("/flake.nix#hostname"),
+            build_attr=None,
+            grouped_nix_args=grouped_nix_args,
+        )
+        == "config.system.build.images.iso"
+    )
+
+    ## build_attr
+    args = argparse.Namespace(image_variant="iso", specialisation=None)
+    assert (
+        s._get_system_attr(
+            action=n.models.Action.BUILD_IMAGE,
+            args=args,
+            flake=None,
+            build_attr=n.BuildAttr.from_arg(None, None),
+            grouped_nix_args=grouped_nix_args,
+        )
+        == "config.system.build.images.iso"
+    )
+
+    # with specialisation
+    ## flake
+    args = argparse.Namespace(image_variant="iso", specialisation="custom-specialisation")
+    assert (
+        s._get_system_attr(
+            action=n.models.Action.BUILD_IMAGE,
+            args=args,
+            flake=n.models.Flake.parse("/flake.nix#hostname"),
+            build_attr=None,
+            grouped_nix_args=grouped_nix_args,
+        )
+        == "config.specialisation.custom-specialisation.configuration.system.build.images.iso"
+    )
+
+    ## build_attr
+    args = argparse.Namespace(image_variant="iso", specialisation="custom-specialisation")
+    assert (
+        s._get_system_attr(
+            action=n.models.Action.BUILD_IMAGE,
+            args=args,
+            flake=None,
+            build_attr=n.BuildAttr.from_arg(None, None),
+            grouped_nix_args=grouped_nix_args,
+        )
+        == "config.specialisation.custom-specialisation.configuration.system.build.images.iso"
+    )
 
 @patch.dict(os.environ, {}, clear=True)
 @patch("os.execve", autospec=True)
