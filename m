From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi: 27 -> 27.1
Date: Thu, 12 Nov 2026 15:47:11 +0000
Message-ID: <587245.patch.04c0b5d5fd19@nixpkgs.nixlore.dev>
In-Reply-To: <587245@nixpkgs.nixlore.dev>
References: <587245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587245/commits/04c0b5d5fd1941a97dc56e252ac53003795478ed
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/systemd/mkosi/compare/v27...v27.1

Changelog: https://github.com/systemd/mkosi/releases/tag/v27.1
---
 ...naries-instead-of-Python-interpreter.patch | 36 +++++++++----------
 .../mk/mkosi/0002-Fix-library-resolving.patch |  2 +-
 .../mkosi/0003-Fix-QEMU-firmware-path.patch   |  2 +-
 pkgs/by-name/mk/mkosi/package.nix             |  4 +--
 4 files changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/mk/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch b/pkgs/by-name/mk/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch
index 35d5bfcedd96..2c99faccd5af 100644
--- a/pkgs/by-name/mk/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch
+++ b/pkgs/by-name/mk/mkosi/0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch
@@ -7,13 +7,13 @@ Rather than calling ukify and mkosi with sys.executable, which doesn't use the P
 
 Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
 ---
- mkosi/__init__.py   | 21 +++++++++++----------
+ mkosi/__init__.py   | 22 ++++++++++++----------
  mkosi/bootloader.py |  3 +--
- mkosi/run.py        | 10 +++++++---
- 3 files changed, 19 insertions(+), 15 deletions(-)
+ mkosi/run.py        |  8 ++++++--
+ 3 files changed, 19 insertions(+), 14 deletions(-)
 
 diff --git a/mkosi/__init__.py b/mkosi/__init__.py
-index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c219890572652e3f350 100644
+index 7f10e34d526fdf1f933c73cd55c7eefeac1b393a..0b81125f4db771911dd921ea9f394588f772d09e 100644
 --- a/mkosi/__init__.py
 +++ b/mkosi/__init__.py
 @@ -639,7 +639,7 @@ def finalize_host_scripts(
@@ -38,7 +38,7 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
              "--bind", "/buildroot", "/",
              "--bind", "/var/tmp", "/var/tmp",
              *apivfs_options(root=Path("/")),
-@@ -1610,7 +1614,7 @@ def run_ukify(
+@@ -1617,7 +1621,7 @@ def run_ukify(
      sign: bool = True,
      json_out: bool = False,
  ) -> dict[str, Any]:
@@ -47,7 +47,7 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
      if not ukify:
          die("Could not find ukify")
  
-@@ -1622,7 +1626,6 @@ def run_ukify(
+@@ -1629,7 +1633,6 @@ def run_ukify(
      (context.workspace / "cmdline").write_text(f"{' '.join(cmdline)}\x00")
  
      cmd = [
@@ -55,7 +55,7 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
          ukify,
          "build",
          *arguments,
-@@ -1717,7 +1720,7 @@ def build_uki(
+@@ -1724,11 +1727,11 @@ def build_uki(
      profiles: Sequence[Path],
      output: Path,
  ) -> dict[str, Any]:
@@ -64,16 +64,12 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
          die("Could not find ukify")
  
      json_out = False
-@@ -1776,7 +1779,7 @@ def build_uki(
-             "--pcr-banks", "sha256",
-         ]  # fmt: skip
+-    ukify_version = systemd_tool_version(python_binary(context.config), ukify, sandbox=context.sandbox)
++    ukify_version = systemd_tool_version(ukify, sandbox=context.sandbox)
  
--        ukify_version = systemd_tool_version(python_binary(context.config), ukify, sandbox=context.sandbox)
-+        ukify_version = systemd_tool_version(ukify, sandbox=context.sandbox)
- 
-         if ukify_version >= "258":
-             cert_parameter = "--pcr-certificate"
-@@ -1838,7 +1841,6 @@ def build_uki(
+     arguments: list[PathString] = [
+         "--os-release", f"@{workdir(context.root / 'usr/lib/os-release')}",
+@@ -1848,7 +1851,6 @@ def build_uki(
          # new .ucode section support?
          if (
              systemd_tool_version(
@@ -81,7 +77,7 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
                  ukify,
                  sandbox=context.sandbox,
              )
-@@ -1906,7 +1908,7 @@ def want_uki(context: Context) -> bool:
+@@ -1916,7 +1918,7 @@ def want_uki(context: Context) -> bool:
          or (
              context.config.unified_kernel_images == UnifiedKernelImage.auto
              and systemd_stub_binary(context).exists()
@@ -90,7 +86,7 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
          )
      )
  
-@@ -2844,9 +2846,9 @@ def check_ukify(
+@@ -2856,9 +2858,9 @@ def check_ukify(
      reason: str,
      hint: Optional[str] = None,
  ) -> None:
@@ -103,7 +99,7 @@ index f4766ae71244a21caa5bcbf5b5376f617c706b33..e022c2e2e3ea267a78c69c2198905726
          die(
              f"Found '{ukify}' with version {v} but version {version} or newer is required to {reason}.",
 diff --git a/mkosi/bootloader.py b/mkosi/bootloader.py
-index 7d434bb4776980c6fa58ae8f7795f3ffc319baeb..8960a6d17d153b06b029f9072a464a12f5cafe65 100644
+index 3260de15feb58543dee77f1f277b447f8d19e7f4..f499e679bac78be6331c958dac1e446fb0d9ca76 100644
 --- a/mkosi/bootloader.py
 +++ b/mkosi/bootloader.py
 @@ -315,8 +315,7 @@ def find_signed_grub_image(context: Context) -> Optional[Path]:
@@ -117,7 +113,7 @@ index 7d434bb4776980c6fa58ae8f7795f3ffc319baeb..8960a6d17d153b06b029f9072a464a12
  
  def extract_pe_section(context: Context, binary: Path, section: str, output: Path) -> Path:
 diff --git a/mkosi/run.py b/mkosi/run.py
-index 159b75c1af1b5d84e409426e566e098571086c8e..68572039cbeddcb1c32ffc1e2ba34c91dede52b0 100644
+index 3e94c5ac446581dd4d71d363d7738678c9a7f567..f8ad9486b1d04f300c57cd57795f22ff19f0f164 100644
 --- a/mkosi/run.py
 +++ b/mkosi/run.py
 @@ -352,7 +352,11 @@ def spawn(
diff --git a/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch b/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch
index ad326bf2d23c..992d79f2cd50 100644
--- a/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch
+++ b/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch
@@ -11,7 +11,7 @@ Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
  1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/mkosi/sandbox.py b/mkosi/sandbox.py
-index 4a41f333a764bc41abbd36302bd9fe86baa45a3f..1f7f133912c022a9fb3258437f4ed09872d79dd4 100755
+index 4867ded501b42d579121b1832f0eca31d13a30b5..4ccc614cb3043192c3cd6b58e5f4553fd838cfd1 100755
 --- a/mkosi/sandbox.py
 +++ b/mkosi/sandbox.py
 @@ -158,7 +158,7 @@ class cap_user_data_t(ctypes.Structure):
diff --git a/pkgs/by-name/mk/mkosi/0003-Fix-QEMU-firmware-path.patch b/pkgs/by-name/mk/mkosi/0003-Fix-QEMU-firmware-path.patch
index e7357b03d9a1..2042ad4a9e59 100644
--- a/pkgs/by-name/mk/mkosi/0003-Fix-QEMU-firmware-path.patch
+++ b/pkgs/by-name/mk/mkosi/0003-Fix-QEMU-firmware-path.patch
@@ -9,7 +9,7 @@ Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/mkosi/qemu.py b/mkosi/qemu.py
-index 4d1bec15605ca36d66a05add0744afdfbdc4853d..d10007ed58ebc16271b313b1a846ca2c24d8ae81 100644
+index 3c4e6bd71a96437cfd3b7f53fde061fed4c034af..1f745b2c7b1d92aaf6e740aa114eb1cb9d2f3beb 100644
 --- a/mkosi/qemu.py
 +++ b/mkosi/qemu.py
 @@ -192,7 +192,7 @@ def find_ovmf_firmware(config: Config, firmware: Firmware) -> Optional[OvmfConfi
diff --git a/pkgs/by-name/mk/mkosi/package.nix b/pkgs/by-name/mk/mkosi/package.nix
index a6be9cf6b042..3cb4deecdf15 100644
--- a/pkgs/by-name/mk/mkosi/package.nix
+++ b/pkgs/by-name/mk/mkosi/package.nix
@@ -65,7 +65,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mkosi";
-  version = "27";
+  version = "27.1";
   pyproject = true;
 
   outputs = [
@@ -77,7 +77,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "systemd";
     repo = "mkosi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uUNPGFXrwTiSC6/EcYIxbAizjcS3Hqe1LABa5BmWGgw=";
+    hash = "sha256-XKoD8+dFDzBVo1h84N27sXIUsJ4kH53MjTkG0qjrFYg=";
   };
 
   patches = [
