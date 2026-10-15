From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: linter fixes
Date: Thu, 15 Oct 2026 21:17:24 +0000
Message-ID: <574612.patch.c2ecc9a2dc40@nixpkgs.nixlore.dev>
In-Reply-To: <574612@nixpkgs.nixlore.dev>
References: <574612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574612/commits/c2ecc9a2dc40d3a135d4748505c1c99cf12f6782
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 11 +++++--
 .../src/nixos_rebuild/services.py             |  8 +++--
 .../nixos-rebuild-ng/src/tests/test_main.py   | 29 ++++++++++++++-----
 .../src/tests/test_services.py                | 18 +++++++++---
 4 files changed, 50 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index fdc41a27f902..e48b6528cd92 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -329,7 +329,10 @@ def get_build_image_name_flake(
             "eval",
             "--json",
             flake.to_attr(
-                get_build_image_attr(specialisation), image_variant, "passthru", "filePath"
+                get_build_image_attr(specialisation),
+                image_variant,
+                "passthru",
+                "filePath",
             ),
             *dict_to_flags(eval_flags),
         ],
@@ -392,11 +395,15 @@ def get_build_image_variants_flake(
     j: ImageVariants = json.loads(r.stdout.strip())
     return j
 
+
 def get_build_image_attr(specialisation: str | None) -> str:
     if specialisation:
-        return f"config.specialisation.{specialisation}.configuration.system.build.images"
+        return (
+            f"config.specialisation.{specialisation}.configuration.system.build.images"
+        )
     return "config.system.build.images"
 
+
 def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
     """Get Nixpkgs path as a Git revision.
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 2b1b3280e67e..1195b20599bf 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -111,10 +111,14 @@ def _get_system_attr(
                     instantiate_flags=grouped_nix_args.common_flags,
                 )
             else:
-                raise NixOSRebuildError("failed to get image variants: both `flake` and `build_attr` are None")
+                raise NixOSRebuildError(
+                    "failed to get image variants: both `flake` and `build_attr` are None"
+                )
 
             _validate_image_variant(args.image_variant, variants)
-            return f"{nix.get_build_image_attr(args.specialisation)}.{args.image_variant}"
+            return (
+                f"{nix.get_build_image_attr(args.specialisation)}.{args.image_variant}"
+            )
 
         case Action.BUILD_VM:
             if args.specialisation:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 403dca07c585..533e31f54102 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -467,6 +467,7 @@ def test_execute_nix_build_vm_with_bootloader_and_specialisation(
         ),
     ]
 
+
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
 def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
@@ -512,7 +513,8 @@ def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
                 "--eval",
                 "--strict",
                 "--json",
-                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  builtins.attrNames set.config.system.build.images\n"
+                "--expr",
+                "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  builtins.attrNames set.config.system.build.images\n",
             ],
             check=True,
             stdout=PIPE,
@@ -523,7 +525,7 @@ def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
                 "nix-build",
                 "<nixpkgs/nixos>",
                 "--attr",
-                "config.system.build.images.azure"
+                "config.system.build.images.azure",
             ],
             check=True,
             stdout=PIPE,
@@ -535,7 +537,8 @@ def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
                 "--eval",
                 "--strict",
                 "--json",
-                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  set.config.system.build.images.azure.passthru.filePath\n"
+                "--expr",
+                "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  set.config.system.build.images.azure.passthru.filePath\n",
             ],
             check=True,
             stdout=PIPE,
@@ -543,9 +546,13 @@ def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
         ),
     ]
 
+
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
-def test_execute_nix_build_image_and_specialisation(mock_run: Mock, tmp_path: Path) -> None:
+def test_execute_nix_build_image_and_specialisation(
+    mock_run: Mock,
+    tmp_path: Path,
+) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -590,7 +597,8 @@ def test_execute_nix_build_image_and_specialisation(mock_run: Mock, tmp_path: Pa
                 "--eval",
                 "--strict",
                 "--json",
-                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  builtins.attrNames set.config.specialisation.custom-specialisation.configuration.system.build.images\n"
+                "--expr",
+                "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  builtins.attrNames set.config.specialisation.custom-specialisation.configuration.system.build.images\n",
             ],
             check=True,
             stdout=PIPE,
@@ -601,7 +609,7 @@ def test_execute_nix_build_image_and_specialisation(mock_run: Mock, tmp_path: Pa
                 "nix-build",
                 "<nixpkgs/nixos>",
                 "--attr",
-                "config.specialisation.custom-specialisation.configuration.system.build.images.azure"
+                "config.specialisation.custom-specialisation.configuration.system.build.images.azure",
             ],
             check=True,
             stdout=PIPE,
@@ -613,7 +621,8 @@ def test_execute_nix_build_image_and_specialisation(mock_run: Mock, tmp_path: Pa
                 "--eval",
                 "--strict",
                 "--json",
-                "--expr", "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  set.config.specialisation.custom-specialisation.configuration.system.build.images.azure.passthru.filePath\n"
+                "--expr",
+                "\nlet\n  value = import <nixpkgs/nixos>;\n  set = if builtins.isFunction value then value {} else value;\nin\n  set.config.specialisation.custom-specialisation.configuration.system.build.images.azure.passthru.filePath\n",
             ],
             check=True,
             stdout=PIPE,
@@ -621,6 +630,7 @@ def test_execute_nix_build_image_and_specialisation(mock_run: Mock, tmp_path: Pa
         ),
     ]
 
+
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
 def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
@@ -704,9 +714,12 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
         ),
     ]
 
+
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
-def test_execute_nix_build_image_flake_and_specialisation(mock_run: Mock, tmp_path: Path) -> None:
+def test_execute_nix_build_image_flake_and_specialisation(
+    mock_run: Mock, tmp_path: Path
+) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index ac16ac3eb3bd..b503bb22f224 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -60,10 +60,15 @@ def test__get_system_attr() -> None:
             == expected_system_attr
         )
 
+
 @patch(
     get_qualified_name(n.nix.run_wrapper, n.nix),
     autospec=True,
-    return_value=CompletedProcess([], 0, stdout='["amazon","azure","cloudstack","digital-ocean","google-compute","hyperv","iso","iso-installer","kexec","kubevirt","linode","lxc","lxc-metadata","oci","openstack","openstack-zfs","proxmox","proxmox-lxc","qemu","qemu-efi","raw","raw-efi","sd-card","vagrant-virtualbox","virtualbox","vmware"]\n'),
+    return_value=CompletedProcess(
+        [],
+        0,
+        stdout='["amazon","azure","cloudstack","digital-ocean","google-compute","hyperv","iso","iso-installer","kexec","kubevirt","linode","lxc","lxc-metadata","oci","openstack","openstack-zfs","proxmox","proxmox-lxc","qemu","qemu-efi","raw","raw-efi","sd-card","vagrant-virtualbox","virtualbox","vmware"]\n',
+    ),
 )
 def test__get_system_attr__build_image(
     mock_run: Mock,
@@ -74,7 +79,7 @@ def test__get_system_attr__build_image(
 
     # both `flake` & `build_attr` None
     args = argparse.Namespace(specialisation=None)
-    with pytest.raises(Exception) as e:
+    with pytest.raises(n.models.NixOSRebuildError):
         s._get_system_attr(
             action=n.models.Action.BUILD_IMAGE,
             args=args,
@@ -112,7 +117,9 @@ def test__get_system_attr__build_image(
 
     # with specialisation
     ## flake
-    args = argparse.Namespace(image_variant="iso", specialisation="custom-specialisation")
+    args = argparse.Namespace(
+        image_variant="iso", specialisation="custom-specialisation"
+    )
     assert (
         s._get_system_attr(
             action=n.models.Action.BUILD_IMAGE,
@@ -125,7 +132,9 @@ def test__get_system_attr__build_image(
     )
 
     ## build_attr
-    args = argparse.Namespace(image_variant="iso", specialisation="custom-specialisation")
+    args = argparse.Namespace(
+        image_variant="iso", specialisation="custom-specialisation"
+    )
     assert (
         s._get_system_attr(
             action=n.models.Action.BUILD_IMAGE,
@@ -137,6 +146,7 @@ def test__get_system_attr__build_image(
         == "config.specialisation.custom-specialisation.configuration.system.build.images.iso"
     )
 
+
 @patch.dict(os.environ, {}, clear=True)
 @patch("os.execve", autospec=True)
 @patch(get_qualified_name(n.nix.run_wrapper, n.nix), autospec=True)
