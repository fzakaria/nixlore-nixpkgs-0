From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.updater: cleanup 'ruff' diagnostics
Date: Sun, 11 Oct 2026 23:16:17 +0000
Message-ID: <573005.patch.00df055728bc@nixpkgs.nixlore.dev>
In-Reply-To: <573005@nixpkgs.nixlore.dev>
References: <573005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573005/commits/00df055728bc486d9b5314e41c6e47a62dbb3396
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../updater/jetbrains_nix_updater/config.py   | 11 +++++--
 .../updater/jetbrains_nix_updater/fetcher.py  | 11 ++++---
 .../updater/jetbrains_nix_updater/ides.py     | 25 ++++++++-------
 .../jetbrains_nix_updater/update_bin.py       |  8 +++--
 .../jetbrains_nix_updater/update_src.py       | 31 ++++++++++++-------
 .../jetbrains_nix_updater/update_src_maven.py | 20 +++++++++---
 .../updater/jetbrains_nix_updater/util.py     | 11 ++++---
 .../editors/jetbrains/updater/main.py         |  7 ++---
 8 files changed, 80 insertions(+), 44 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
index 0b12e261742b..a864b26c8021 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
@@ -1,17 +1,22 @@
-import os
-
 import dataclasses
+import os
 from pathlib import Path
 
 SUPPORTED_SYSTEMS = ["x86_64-linux", "aarch64-linux", "aarch64-darwin"]
 
 
+class CannotFindNixpkgsRootException(Exception):
+    "raised when Nixpkgs cannot be found automatically"
+
+
 def find_nixpkgs(current_path: Path) -> Path:
     if current_path.joinpath("flake.nix").exists():
         return current_path
     parent = current_path.parent
     if parent == current_path:
-        raise Exception("nixpkgs could not be found, please provide --nixpkgs-root")
+        raise CannotFindNixpkgsRootException(
+            "nixpkgs could not be found, please provide --nixpkgs-root"
+        )
     return find_nixpkgs(parent)
 
 
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
index 9a1e775e29e8..dbe43e8ec2c2 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
@@ -1,6 +1,5 @@
-import sys
-
 import dataclasses
+import sys
 from urllib import request
 from urllib.error import HTTPError
 
@@ -15,6 +14,10 @@ from jetbrains_nix_updater.util import one_or_more
 UPDATES_URL = "https://www.jetbrains.com/updates/updates.xml"
 
 
+class NoUrlForSystemException(Exception):
+    "raised when there is no URL available for a specific system"
+
+
 @dataclasses.dataclass(slots=True)
 class VersionInfo:
     version: str
@@ -23,7 +26,7 @@ class VersionInfo:
 
     def download_sha256(self, system: str) -> str:
         if self.urls[system] is None:
-            raise Exception("No URL available")
+            raise NoUrlForSystemException(f"No URL available for {system}")
         print(f"[.] Downloading sha256 for {self.urls[system]}")
         url = f"{self.urls[system]}.sha256"
         download_response = requests.get(url)
@@ -90,7 +93,7 @@ class VersionFetcher:
                 build_number=new_build_number,
                 urls=download_urls,
             )
-        except Exception as e:
+        except Exception as e:  # noqa: BLE001 -- Intentional safety net for unhandled fetch exceptions
             print(
                 f"[!] exception while trying to fetch version: {e} - skipping!",
                 file=sys.stderr,
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
index 4abfdde4c8d4..59bf4c73e708 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
@@ -1,12 +1,11 @@
-import sys
-
-from subprocess import CalledProcessError
-from typing import Iterable, TypedDict
-
 import dataclasses
+from collections.abc import Iterable
 from pathlib import Path
+from typing import TypedDict
+
 
-from jetbrains_nix_updater.util import run_command
+class MissingIdeException(Exception):
+    "Raised when an IDE is not found"
 
 
 class UpdateInfo(TypedDict):
@@ -31,10 +30,12 @@ def is_source_ide(ide_name: str):
     return ide_name.endswith("-oss")
 
 
-def get_single_ide(update_info: dict[str, UpdateInfo], nixpkgs_root: Path, name: str) -> Ide:
+def get_single_ide(
+    update_info: dict[str, UpdateInfo], nixpkgs_root: Path, name: str
+) -> Ide:
     drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
     if not drv_path.exists():
-        raise Exception(f"IDE not found at {drv_path}")
+        raise MissingIdeException(f"IDE not found at {drv_path}")
     return Ide(
         name=name,
         drv_path=drv_path,
@@ -43,12 +44,14 @@ def get_single_ide(update_info: dict[str, UpdateInfo], nixpkgs_root: Path, name:
     )
 
 
-def get_all_ides(update_info: dict[str, UpdateInfo], nixpkgs_root: Path) -> Iterable[Ide]:
-    for name, update_info in update_info.items():
+def get_all_ides(
+    update_info: dict[str, UpdateInfo], nixpkgs_root: Path
+) -> Iterable[Ide]:
+    for name, info in update_info.items():
         drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
         yield Ide(
             name=name,
             drv_path=drv_path,
             is_source=is_source_ide(name),
-            update_info=update_info,
+            update_info=info,
         )
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
index 2e4566abbd1e..9ed68329abf6 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
@@ -3,7 +3,11 @@ import sys
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionInfo
 from jetbrains_nix_updater.ides import Ide
-from jetbrains_nix_updater.util import replace_blocks, convert_hash_to_sri
+from jetbrains_nix_updater.util import (
+    UpdateScriptBlockException,
+    convert_hash_to_sri,
+    replace_blocks,
+)
 
 
 def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
@@ -36,6 +40,6 @@ def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
             ],
         )
         return True
-    except Exception as e:
+    except UpdateScriptBlockException as e:
         print(f"[!] Writing update info to file failed: {e}", file=sys.stderr)
         return False
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index 65ae8571e46c..97a788e17be8 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -1,25 +1,30 @@
-import os.path
-import sys
-
 import json
 import re
+import sys
 from pathlib import Path
-from xmltodict import parse
 from subprocess import CalledProcessError
 
+from xmltodict import parse
+
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionInfo
 from jetbrains_nix_updater.ides import Ide, by_name_path
 from jetbrains_nix_updater.update_src_maven import (
-    get_maven_deps_for_ide,
     ensure_is_list,
+    get_maven_deps_for_ide,
+)
+from jetbrains_nix_updater.util import (
+    UpdateScriptBlockException,
+    convert_hash_to_sri,
+    replace_blocks,
+    run_command,
 )
-from jetbrains_nix_updater.util import replace_blocks, run_command, convert_hash_to_sri
 
 
 def jar_repositories(root_path: Path) -> list[str]:
     repositories = []
-    file_contents = parse(open(root_path / ".idea" / "jarRepositories.xml").read())
+    with open(root_path / ".idea" / "jarRepositories.xml") as f:
+        file_contents = parse(f.read())
     component = file_contents["project"]["component"]
     if component["@name"] != "RemoteRepositoriesConfiguration":
         return repositories
@@ -39,7 +44,8 @@ def jar_repositories(root_path: Path) -> list[str]:
 
 
 def kotlin_jps_plugin_info(root_path: Path) -> tuple[str, str]:
-    file_contents = parse(open(root_path / ".idea" / "kotlinc.xml").read())
+    with open(root_path / ".idea" / "kotlinc.xml") as f:
+        file_contents = parse(f.read())
     components = file_contents["project"]["component"]
     for component in components:
         if component["@name"] != "KotlinJpsPluginSettings":
@@ -62,7 +68,8 @@ def kotlin_jps_plugin_info(root_path: Path) -> tuple[str, str]:
 
 
 def requested_kotlinc_version(root_path: Path) -> str:
-    file_contents = parse(open(root_path / ".idea" / "kotlinc.xml").read())
+    with open(root_path / ".idea" / "kotlinc.xml") as f:
+        file_contents = parse(f.read())
     components = file_contents["project"]["component"]
     for component in components:
         if component["@name"] != "KotlinJpsPluginSettings":
@@ -206,14 +213,16 @@ def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
                 )
             ],
         )
-    except Exception as e:
+    except UpdateScriptBlockException as e:
         print(f"[!] Writing update info to file failed: {e}", file=sys.stderr)
         return False
 
     if not config.no_maven_deps:
         print("[*] Collecting maven hashes")
         maven_hashes = get_maven_deps_for_ide(config, ide)
-        maven_out_path = by_name_path(ide.name, config.nixpkgs_root) / "maven_artefacts.json"
+        maven_out_path = (
+            by_name_path(ide.name, config.nixpkgs_root) / "maven_artefacts.json"
+        )
         if config.dry_run:
             assert maven_out_path.parent.exists()
             print(f"[D] --dry-run: {maven_out_path} not modified", file=sys.stderr)
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
index f3dc4cfb748a..97bf8424b24e 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
@@ -1,8 +1,10 @@
 import bisect
 import os
+import sys
 from pathlib import Path
 from tempfile import TemporaryDirectory
 from urllib.parse import urlparse
+
 from xmltodict import parse
 
 from jetbrains_nix_updater.config import UpdaterConfig
@@ -31,7 +33,11 @@ def add_entries(sources, targets, hashes):
         if path == target["@url"]:
             raise ValueError(f"Unexpected target path {path}")
 
-        bisect.insort(hashes, {"url": url, "hash": artefact["sha256sum"], "path": path}, key=lambda e: e["url"])
+        bisect.insort(
+            hashes,
+            {"url": url, "hash": artefact["sha256sum"], "path": path},
+            key=lambda e: e["url"],
+        )
 
 
 def add_libraries(
@@ -39,7 +45,8 @@ def add_libraries(
 ):
     library_paths = os.listdir(root_path + "/libraries/")
     for path in library_paths:
-        file_contents = parse(open(root_path + "/libraries/" + path).read())
+        with open(root_path + "/libraries/" + path) as f:
+            file_contents = parse(f.read())
         if "properties" not in file_contents["component"]["library"]:
             continue
         sources = ensure_is_list(
@@ -52,17 +59,20 @@ def add_libraries(
         )
         add_entries(sources, targets, hashes)
 
-    modules_xml = parse(open(root_path + "/modules.xml").read())
+    with open(root_path + "/modules.xml") as f:
+        modules_xml = parse(f.read())
     for module in modules_xml["project"]["component"]["modules"]["module"]:
         projects_to_process.append(module["@filepath"])
 
 
 def add_iml(path: str, hashes: list[dict[str, str]], projects_to_process: list[str]):
     try:
-        contents = parse(open(path).read())
+        with open(path) as f:
+            contents = parse(f.read())
     except FileNotFoundError:
         print(
-            f"Warning: path {path} does not exist (did you forget the android directory?)"
+            f"Warning: path {path} does not exist (did you forget the android directory?)",
+            file=sys.stderr,
         )
         return
     for manager in ensure_is_list(contents["module"]["component"]):
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
index c3bdcc226dcd..1031d9b77240 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
@@ -1,12 +1,15 @@
-import sys
-from typing import Iterable
-
 import subprocess
+import sys
+from collections.abc import Iterable
 from pathlib import Path
 
 from jetbrains_nix_updater.config import UpdaterConfig
 
 
+class UpdateScriptBlockException(Exception):
+    "Raised when an update-script-{start,end} block is malformed"
+
+
 def run_command(cmd: list[str], **kwargs) -> str:
     result = subprocess.run(cmd, capture_output=True, check=True, text=True, **kwargs)
     return result.stdout.strip()
@@ -74,7 +77,7 @@ def replace_blocks(
             elif not have_found_start or have_found_end:
                 lines.append(line)
         if not have_found_start or not have_found_end:
-            raise Exception(
+            raise UpdateScriptBlockException(
                 f"Either start or end marker for `{name}` block missing in `{file}`"
             )
 
diff --git a/pkgs/applications/editors/jetbrains/updater/main.py b/pkgs/applications/editors/jetbrains/updater/main.py
index 4d8a0a9cd7ef..ad1a84365433 100755
--- a/pkgs/applications/editors/jetbrains/updater/main.py
+++ b/pkgs/applications/editors/jetbrains/updater/main.py
@@ -1,13 +1,12 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i python3 -p python3 python3.pkgs.packaging python3.pkgs.xmltodict python3.pkgs.requests nurl
-import sys
-
 import argparse
 import json
+import sys
 
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionFetcher
-from jetbrains_nix_updater.ides import get_single_ide, get_all_ides
+from jetbrains_nix_updater.ides import get_all_ides, get_single_ide
 from jetbrains_nix_updater.update_bin import run_bin_update
 from jetbrains_nix_updater.update_src import run_src_update
 
@@ -84,7 +83,7 @@ def main():
                 success &= run_src_update(ide, info, config)
             else:
                 success &= run_bin_update(ide, info, config)
-    exit(0 if success else 1)
+    sys.exit(not success)
 
 
 if __name__ == "__main__":
