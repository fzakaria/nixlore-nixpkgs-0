From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protontricks: 1.14.1 -> 1.15.0
Date: Wed, 07 Oct 2026 14:06:41 +0000
Message-ID: <571331.patch.3cf6f38b6233@nixpkgs.nixlore.dev>
In-Reply-To: <571331@nixpkgs.nixlore.dev>
References: <571331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571331/commits/3cf6f38b6233d720ab04909d908d59af4df572b0
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protontricks/package.nix      | 17 ++++-----
 .../pr/protontricks/revert-vendored-vdf.patch | 35 +++++++++++++++++++
 pkgs/by-name/pr/protontricks/steam-run.patch  | 14 ++++----
 3 files changed, 51 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
index 2a92972e44a0..228e6477c699 100644
--- a/pkgs/by-name/pr/protontricks/package.nix
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -5,7 +5,6 @@
   replaceVars,
   writeShellScript,
   steam,
-  fetchpatch2,
   winetricks,
   yad,
   nix-update-script,
@@ -25,14 +24,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "protontricks";
-  version = "1.14.1";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matoking";
     repo = "protontricks";
     tag = finalAttrs.version;
-    hash = "sha256-pTBpzSBGFUmol3Osb78yhyZup2DogLpNaBg/kF0dVGI=";
+    hash = "sha256-+XD6RxQKXhrvJI3z3NBAhNP/KKHkUG+fGyvTkztH5G4=";
   };
 
   patches = [
@@ -45,13 +44,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
 
     # Revert vendored vdf since our vdf includes `appinfo.vdf` v29 support
-    (fetchpatch2 {
-      url = "https://github.com/Matoking/protontricks/commit/4198b7ea82369a91e3084d6e185f9b370f78eaec.patch";
-      revert = true;
-      hash = "sha256-1U/LiAliKtk3ygbIBsmoavXN0RSykiiegtml+bO8CnI=";
-    })
+    # See https://github.com/Matoking/protontricks/commit/4198b7ea82369a91e3084d6e185f9b370f78eaec
+    ./revert-vendored-vdf.patch
   ];
 
+  # Contents of vendored vdf are removed manually to reduce the size of the revert patch
+  postPatch = ''
+    rm -rf src/protontricks/_vdf
+  '';
+
   build-system = with python3Packages; [ setuptools-scm ];
 
   dependencies = with python3Packages; [
diff --git a/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch b/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch
new file mode 100644
index 000000000000..a3dc8f90220b
--- /dev/null
+++ b/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch
@@ -0,0 +1,35 @@
+diff --git a/src/protontricks/steam.py b/src/protontricks/steam.py
+index 9cff490..4e6f069 100644
+--- a/src/protontricks/steam.py
++++ b/src/protontricks/steam.py
+@@ -11,7 +11,6 @@ from pathlib import Path
+ 
+ import vdf
+ 
+-from ._vdf import binary_loads as vendored_binary_loads
+ from .util import is_arm64, is_steam_deck, is_steam_frame, lower_dict
+ 
+ __all__ = (
+@@ -651,19 +650,9 @@ def iter_appinfo_sections(path):
+ 
+             i += section_size
+ 
+-            try:
+-                vdf_d = vdf.binary_loads(
+-                    data[i:i+vdf_section_size], key_table=key_table
+-                )
+-            except TypeError:
+-                # System 'vdf' is too old and does not support 'key_table',
+-                # use the bundled one instead. This is cursed, but it's
+-                # so far the only reasonable option without a proper maintained
+-                # release on PyPI.
+-                vdf_d = vendored_binary_loads(
+-                    data[i:i+vdf_section_size], key_table=key_table
+-                )
+-
++            vdf_d = vdf.binary_loads(
++                data[i:i+vdf_section_size], key_table=key_table
++            )
+             vdf_d = lower_dict(vdf_d)
+             yield vdf_d
+ 
diff --git a/pkgs/by-name/pr/protontricks/steam-run.patch b/pkgs/by-name/pr/protontricks/steam-run.patch
index 8f8f921ec7a6..1e062de3a1ed 100644
--- a/pkgs/by-name/pr/protontricks/steam-run.patch
+++ b/pkgs/by-name/pr/protontricks/steam-run.patch
@@ -1,5 +1,5 @@
 diff --git a/src/protontricks/data/scripts/bwrap_launcher.sh b/src/protontricks/data/scripts/bwrap_launcher.sh
-index 922c59d..54742a4 100644
+index 2b89354..88e37d8 100644
 --- a/src/protontricks/data/scripts/bwrap_launcher.sh
 +++ b/src/protontricks/data/scripts/bwrap_launcher.sh
 @@ -1,4 +1,4 @@
@@ -9,7 +9,7 @@ index 922c59d..54742a4 100644
  set -o errexit
  
 diff --git a/src/protontricks/data/scripts/wine_launch.sh b/src/protontricks/data/scripts/wine_launch.sh
-index 1b0a0ce..127f13e 100644
+index 4d1b286..40665b9 100644
 --- a/src/protontricks/data/scripts/wine_launch.sh
 +++ b/src/protontricks/data/scripts/wine_launch.sh
 @@ -1,4 +1,4 @@
@@ -29,10 +29,10 @@ index 8168dae..cb3e7d9 100644
  # for the duration of the Protontricks session.
  # This is accomplished by launching a simple Windows batch script that will
 diff --git a/src/protontricks/util.py b/src/protontricks/util.py
-index 0c7de98..afea7e4 100644
+index 9f0789b..7a4a88a 100644
 --- a/src/protontricks/util.py
 +++ b/src/protontricks/util.py
-@@ -99,7 +99,7 @@ def get_host_library_paths():
+@@ -147,7 +147,7 @@ def get_host_library_paths():
      # Since that command is unavailable with newer Steam Runtime releases,
      # do it ourselves here.
      result = run(
@@ -42,10 +42,10 @@ index 0c7de98..afea7e4 100644
      )
      lines = result.stdout.decode("utf-8").split("\n")
 diff --git a/tests/conftest.py b/tests/conftest.py
-index fdb44ed..4758799 100644
+index 2c39730..d78128f 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -175,7 +175,7 @@ def steam_runtime_dir(steam_dir):
+@@ -179,7 +179,7 @@ def steam_runtime_dir(steam_dir):
      """
      (steam_dir.parent / "root" / "ubuntu12_32" / "steam-runtime").mkdir(parents=True)
      (steam_dir.parent / "root" / "ubuntu12_32" / "steam-runtime" / "run.sh").write_text(
@@ -54,7 +54,7 @@ index fdb44ed..4758799 100644
          """if [ "$1" = "--print-steam-runtime-library-paths" ]; then\n"""
          "    echo 'fake_steam_runtime/lib:fake_steam_runtime/lib64'\n"
          "fi"
-@@ -768,7 +768,7 @@ def xdg_user_dir_bin(home_dir):
+@@ -782,7 +782,7 @@ def xdg_user_dir_bin(home_dir):
      # Only mock PICTURES and DOWNLOAD; mocking everything isn't necessary
      # for the tests.
      (home_dir / ".local" / "bin" / "xdg-user-dir").write_text(
