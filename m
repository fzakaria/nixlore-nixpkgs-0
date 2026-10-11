From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jetbrains.updater: de-couple IDE `drv_path` and `package_dir`
Date: Sun, 11 Oct 2026 23:16:25 +0000
Message-ID: <573006.patch.5680b73ffc2c@nixpkgs.nixlore.dev>
In-Reply-To: <573006@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006/commits/5680b73ffc2ced4e659348390215d7cbeb42c14f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../updater/jetbrains_nix_updater/ides.py      | 18 +++++++++++-------
 .../jetbrains_nix_updater/update_src.py        |  6 ++----
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
index c18fc6679103..7f59f2efd741 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
@@ -17,9 +17,13 @@ class UpdateInfo(TypedDict):
 @dataclasses.dataclass
 class Ide:
     name: str
-    drv_path: Path
+    package_dir: Path
     update_info: UpdateInfo | None
 
+    @property
+    def drv_path(self) -> Path:
+        return self.package_dir / "package.nix"
+
     @cached_property
     def is_source(self) -> bool:
         return self.name.endswith("-oss")
@@ -31,12 +35,13 @@ class Ide:
         nixpkgs_root: Path,
         name: str,
     ) -> Self:
-        drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
-        if not drv_path.exists():
-            raise MissingIdeException(f"IDE not found at {drv_path}")
+        package_dir = by_name_path(name, nixpkgs_root)
+        package_file = package_dir / "package.nix"
+        if not package_file.exists():
+            raise MissingIdeException(f"IDE not found at {package_file}")
         return cls(
             name=name,
-            drv_path=drv_path,
+            package_dir=package_dir,
             update_info=update_info.get(name),
         )
 
@@ -47,10 +52,9 @@ class Ide:
         nixpkgs_root: Path,
     ) -> Iterable[Self]:
         for name, info in update_info.items():
-            drv_path = by_name_path(name, nixpkgs_root) / "package.nix"
             yield cls(
                 name=name,
-                drv_path=drv_path,
+                package_dir=by_name_path(name, nixpkgs_root),
                 update_info=info,
             )
 
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index fe6b3e056054..6aee457c53d3 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -8,7 +8,7 @@ from xmltodict import parse
 
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionInfo
-from jetbrains_nix_updater.ides import Ide, by_name_path
+from jetbrains_nix_updater.ides import Ide
 from jetbrains_nix_updater.update_src_maven import (
     ensure_is_list,
     get_maven_deps_for_ide,
@@ -230,9 +230,7 @@ def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
     if not config.no_maven_deps:
         print("[*] Collecting maven hashes")
         maven_hashes = get_maven_deps_for_ide(config, ide)
-        maven_out_path = (
-            by_name_path(ide.name, config.nixpkgs_root) / "maven_artefacts.json"
-        )
+        maven_out_path = ide.package_dir / "maven_artefacts.json"
         if config.dry_run:
             assert maven_out_path.parent.exists()
             print(f"[D] --dry-run: {maven_out_path} not modified", file=sys.stderr)
