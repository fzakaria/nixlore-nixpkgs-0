From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protontricks: 1.15.0 -> 1.15.1
Date: Sat, 21 Nov 2026 17:44:03 +0000
Message-ID: <591387.patch.a4dbb64da0a8@nixpkgs.nixlore.dev>
In-Reply-To: <591387@nixpkgs.nixlore.dev>
References: <591387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591387/commits/a4dbb64da0a8801724bdcbbf7dd41990f1951acb
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protontricks/package.nix      |  4 +-
 .../pr/protontricks/revert-vendored-vdf.patch | 41 +++++++++----------
 pkgs/by-name/pr/protontricks/steam-run.patch  |  2 +-
 3 files changed, 22 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
index 7c56133cf359..1098ac1364a2 100644
--- a/pkgs/by-name/pr/protontricks/package.nix
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -24,14 +24,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "protontricks";
-  version = "1.15.0";
+  version = "1.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matoking";
     repo = "protontricks";
     tag = finalAttrs.version;
-    hash = "sha256-+XD6RxQKXhrvJI3z3NBAhNP/KKHkUG+fGyvTkztH5G4=";
+    hash = "sha256-3AS/19bhQhQjgt7a5/RDS0lvfRa6Ex8OI93e1v0pmyg=";
   };
 
   patches = [
diff --git a/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch b/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch
index a3dc8f90220b..002fcf09875d 100644
--- a/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch
+++ b/pkgs/by-name/pr/protontricks/revert-vendored-vdf.patch
@@ -1,5 +1,5 @@
 diff --git a/src/protontricks/steam.py b/src/protontricks/steam.py
-index 9cff490..4e6f069 100644
+index 986b878..db34fe8 100644
 --- a/src/protontricks/steam.py
 +++ b/src/protontricks/steam.py
 @@ -11,7 +11,6 @@ from pathlib import Path
@@ -10,26 +10,23 @@ index 9cff490..4e6f069 100644
  from .util import is_arm64, is_steam_deck, is_steam_frame, lower_dict
  
  __all__ = (
-@@ -651,19 +650,9 @@ def iter_appinfo_sections(path):
- 
-             i += section_size
- 
--            try:
--                vdf_d = vdf.binary_loads(
--                    data[i:i+vdf_section_size], key_table=key_table
--                )
--            except TypeError:
--                # System 'vdf' is too old and does not support 'key_table',
--                # use the bundled one instead. This is cursed, but it's
--                # so far the only reasonable option without a proper maintained
--                # release on PyPI.
--                vdf_d = vendored_binary_loads(
--                    data[i:i+vdf_section_size], key_table=key_table
--                )
+@@ -597,18 +596,8 @@ def _appinfo_vdf_binary_loads(data, key_table):
+     """
+     Load binary VDF segment extracted from an appinfo.vdf file
+     using a key table.
 -
-+            vdf_d = vdf.binary_loads(
-+                data[i:i+vdf_section_size], key_table=key_table
-+            )
-             vdf_d = lower_dict(vdf_d)
-             yield vdf_d
+-    Not all distros provide a VDF library that support the new `key_table`
+-    parameter, so use a vendored copy of vdf as a fallback.
+     """
+-    try:
+-        return vdf.binary_loads(data, key_table=key_table)
+-    except TypeError:
+-        # System 'vdf' is too old and does not support 'key_table',
+-        # use the bundled one instead. This is cursed, but it's
+-        # so far the only reasonable option without a proper maintained
+-        # release on PyPI.
+-        return vendored_binary_loads(data, key_table=key_table)
++    return vdf.binary_loads(data, key_table=key_table)
+ 
  
+ def _iter_v40_appinfo(data, start):
diff --git a/pkgs/by-name/pr/protontricks/steam-run.patch b/pkgs/by-name/pr/protontricks/steam-run.patch
index 1e062de3a1ed..b7736ff2b1ab 100644
--- a/pkgs/by-name/pr/protontricks/steam-run.patch
+++ b/pkgs/by-name/pr/protontricks/steam-run.patch
@@ -42,7 +42,7 @@ index 9f0789b..7a4a88a 100644
      )
      lines = result.stdout.decode("utf-8").split("\n")
 diff --git a/tests/conftest.py b/tests/conftest.py
-index 2c39730..d78128f 100644
+index 404758f..e4d8969 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
 @@ -179,7 +179,7 @@ def steam_runtime_dir(steam_dir):
