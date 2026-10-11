From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jetbrains.updater: encapsulate IDE fetching within Ide class
Date: Sun, 11 Oct 2026 23:16:24 +0000
Message-ID: <573006.patch.a610a228e0a0@nixpkgs.nixlore.dev>
In-Reply-To: <573006@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006/commits/a610a228e0a0ae1d51d6c1fe9c3504344a798b5d
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, drop `slots=True` to enable use of `@cached_property`.
---
 .../updater/jetbrains_nix_updater/ides.py     | 71 ++++++++++---------
 .../editors/jetbrains/updater/main.py         |  6 +-
 2 files changed, 40 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
index 59bf4c73e708..c18fc6679103 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
@@ -1,7 +1,8 @@
 import dataclasses
 from collections.abc import Iterable
+from functools import cached_property
 from pathlib import Path
-from typing import TypedDict
+from typing import Self, TypedDict
 
 
 class MissingIdeException(Exception):
@@ -13,45 +14,47 @@ class UpdateInfo(TypedDict):
     urls: dict[str, str]
 
 
-@dataclasses.dataclass(slots=True)
+@dataclasses.dataclass
 class Ide:
     name: str
     drv_path: Path
-    is_source: bool
     update_info: UpdateInfo | None
 
-
-def by_name_path(ide_name: str, nixpkgs_root: Path) -> Path:
-    by_name_stem = ide_name[0:2]
-    return nixpkgs_root / "pkgs" / "by-name" / by_name_stem / ide_name
-
-
-def is_source_ide(ide_name: str):
-    return ide_name.endswith("-oss")
-
-
-def get_single_ide(
-    update_info: dict[str, UpdateInfo], nixpkgs_root: Path, name: str
-) -> Ide:
-    drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
-    if not drv_path.exists():
-        raise MissingIdeException(f"IDE not found at {drv_path}")
-    return Ide(
-        name=name,
-        drv_path=drv_path,
-        is_source=is_source_ide(name),
-        update_info=update_info.get(name),
-    )
-
-
-def get_all_ides(
-    update_info: dict[str, UpdateInfo], nixpkgs_root: Path
-) -> Iterable[Ide]:
-    for name, info in update_info.items():
+    @cached_property
+    def is_source(self) -> bool:
+        return self.name.endswith("-oss")
+
+    @classmethod
+    def get(
+        cls,
+        update_info: dict[str, UpdateInfo],
+        nixpkgs_root: Path,
+        name: str,
+    ) -> Self:
         drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
-        yield Ide(
+        if not drv_path.exists():
+            raise MissingIdeException(f"IDE not found at {drv_path}")
+        return cls(
             name=name,
             drv_path=drv_path,
-            is_source=is_source_ide(name),
-            update_info=info,
+            update_info=update_info.get(name),
         )
+
+    @classmethod
+    def get_all(
+        cls,
+        update_info: dict[str, UpdateInfo],
+        nixpkgs_root: Path,
+    ) -> Iterable[Self]:
+        for name, info in update_info.items():
+            drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
+            yield cls(
+                name=name,
+                drv_path=drv_path,
+                update_info=info,
+            )
+
+
+def by_name_path(ide_name: str, nixpkgs_root: Path) -> Path:
+    by_name_stem = ide_name[0:2]
+    return nixpkgs_root / "pkgs" / "by-name" / by_name_stem / ide_name
diff --git a/pkgs/applications/editors/jetbrains/updater/main.py b/pkgs/applications/editors/jetbrains/updater/main.py
index ad1a84365433..977f8dce0e2b 100755
--- a/pkgs/applications/editors/jetbrains/updater/main.py
+++ b/pkgs/applications/editors/jetbrains/updater/main.py
@@ -6,7 +6,7 @@ import sys
 
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionFetcher
-from jetbrains_nix_updater.ides import get_all_ides, get_single_ide
+from jetbrains_nix_updater.ides import Ide
 from jetbrains_nix_updater.update_bin import run_bin_update
 from jetbrains_nix_updater.update_src import run_src_update
 
@@ -52,9 +52,9 @@ def main():
     version_fetcher = VersionFetcher()
 
     ides_to_run_for = (
-        [get_single_ide(update_info, config.nixpkgs_root, config.ide)]
+        [Ide.get(update_info, config.nixpkgs_root, config.ide)]
         if config.ide is not None
-        else list(get_all_ides(update_info, config.nixpkgs_root))
+        else list(Ide.get_all(update_info, config.nixpkgs_root))
     )
 
     print(f"[.] found IDEs to update: {', '.join(ide.name for ide in ides_to_run_for)}")
