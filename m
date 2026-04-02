From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] jetbrains.*: updater: support for oss bazel builds
Date: Thu, 02 Apr 2026 22:28:29 +0000
Message-ID: <506152.patch.4aacf6c8386a@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/4aacf6c8386aec25b58be65922bd1351d7af9fed
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/idea-oss.nix       |   5 +-
 .../editors/jetbrains/ides/pycharm-oss.nix    |   5 +-
 .../updater/jetbrains_nix_updater/config.py   |   2 -
 .../updater/jetbrains_nix_updater/ides.py     |  18 +-
 .../jetbrains_nix_updater/update_bin.py       |   6 +-
 .../jetbrains_nix_updater/update_src.py       | 313 +++++++++++-------
 .../jetbrains_nix_updater/update_src_maven.py | 112 -------
 .../updater/jetbrains_nix_updater/util.py     |  56 +++-
 .../editors/jetbrains/updater/main.py         |  19 +-
 9 files changed, 271 insertions(+), 265 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index 252fb538c288..a5f237173863 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -34,12 +34,11 @@ let
           "0012-DRAFT-add-WindowsFileSystem-readdir-to-traverse-entr.patch"
           "0013-DRAFT-switch-to-jbrsdk-v25b176.4.patch"
           "0014-DRAFT-switch-back-to-zulu-v21.40.17-on-windows-arm64.patch"
-          #"0015-Allow-platform-specific-startup-bazelrc-flags.patch"
         ];
       };
       registry = {
-        rev = "3934afcc4a205b64b528d15612affb3c28a5ad93";
-        hash = "sha256-fU8h6Nu0UJgj0gU+5tH8C3l/RpKHSmZm377rQvJd1jw=";
+        rev = "694f4e0ff33369796b1aaf52a5d11e3128003299";
+        hash = "sha256-Cj158kkb8jr9t5mMmMcelkwRzkvmfV1sdG+LVFytLPM=";
       };
       repoCacheFODHashes = {
         x86_64-linux = "sha256-tTlUP8DcSS2lemXtDIu4QTcvi65PAM0FaU5i8XCKY7Q=";
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index a905e88af99a..906cfcb9eae1 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -33,12 +33,11 @@ let
           "0012-DRAFT-add-WindowsFileSystem-readdir-to-traverse-entr.patch"
           "0013-DRAFT-switch-to-jbrsdk-v25b176.4.patch"
           "0014-DRAFT-switch-back-to-zulu-v21.40.17-on-windows-arm64.patch"
-          #"0015-Allow-platform-specific-startup-bazelrc-flags.patch"
         ];
       };
       registry = {
-        rev = "3934afcc4a205b64b528d15612affb3c28a5ad93";
-        hash = "sha256-fU8h6Nu0UJgj0gU+5tH8C3l/RpKHSmZm377rQvJd1jw=";
+        rev = "694f4e0ff33369796b1aaf52a5d11e3128003299";
+        hash = "sha256-Cj158kkb8jr9t5mMmMcelkwRzkvmfV1sdG+LVFytLPM=";
       };
       repoCacheFODHashes = {
         x86_64-linux = "sha256-Jk2kFih5G4xU4IRNXKKYf5Gqus2RmMI07zhMk3tXBx8=";
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
index 0449427e945f..55b1c09d74f1 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/config.py
@@ -23,7 +23,6 @@ class UpdaterConfig:
     old_version: str | None
     no_bin: bool
     no_src: bool
-    no_maven_deps: bool
 
     def __init__(self, argparse_result):
         self.nixpkgs_root = (
@@ -46,4 +45,3 @@ class UpdaterConfig:
         )
         self.no_bin = argparse_result.no_bin
         self.no_src = argparse_result.no_src
-        self.no_maven_deps = argparse_result.no_maven_deps
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
index bbe68b3a7d2f..a857b341972c 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
@@ -1,7 +1,7 @@
 import sys
 
 from subprocess import CalledProcessError
-from typing import Iterable, TypedDict
+from typing import Iterable, TypedDict, AsyncGenerator, TypeVar
 
 import dataclasses
 from pathlib import Path
@@ -22,11 +22,11 @@ class Ide:
     update_info: UpdateInfo | None
 
 
-def is_source_ide(drv_path: Path):
+async def is_source_ide(drv_path: Path):
     assert " " not in str(drv_path)
     try:
         return (
-            run_command(
+            await run_command(
                 [
                     "nix-instantiate",
                     "--eval",
@@ -41,24 +41,28 @@ def is_source_ide(drv_path: Path):
         exit(1)
 
 
-def get_single_ide(update_info: dict[str, UpdateInfo], jb_root: Path, name: str) -> Ide:
+async def get_single_ide(
+    update_info: dict[str, UpdateInfo], jb_root: Path, name: str
+) -> Ide:
     drv_path = jb_root / "ides" / f"{name}.nix"
     if not drv_path.exists():
         raise Exception(f"IDE not found at {drv_path}")
     return Ide(
         name=name,
         drv_path=drv_path,
-        is_source=is_source_ide(drv_path),
+        is_source=await is_source_ide(drv_path),
         update_info=update_info.get(name),
     )
 
 
-def get_all_ides(update_info: dict[str, UpdateInfo], jb_root: Path) -> Iterable[Ide]:
+async def get_all_ides(
+    update_info: dict[str, UpdateInfo], jb_root: Path
+) -> AsyncGenerator[Ide]:
     for file in sorted((jb_root / "ides").iterdir()):
         if file.suffix == ".nix":
             yield Ide(
                 name=file.stem,
                 drv_path=file,
-                is_source=is_source_ide(file),
+                is_source=await is_source_ide(file),
                 update_info=update_info.get(file.stem),
             )
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
index 2e4566abbd1e..945ee7d82938 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
@@ -6,17 +6,17 @@ from jetbrains_nix_updater.ides import Ide
 from jetbrains_nix_updater.util import replace_blocks, convert_hash_to_sri
 
 
-def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
+async def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
     urls_nix = ""
     for system, url in info.urls.items():
         urls_nix += f"""
         {system} = {{
           url = "{url}";
-          hash = "{convert_hash_to_sri(info.download_sha256(system))}";
+          hash = "{await convert_hash_to_sri(info.download_sha256(system))}";
         }};"""
 
     try:
-        replace_blocks(
+        await replace_blocks(
             config,
             ide.drv_path,
             [
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index f761a51034a3..f93231cbabf4 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -1,81 +1,22 @@
 import sys
 
-import json
-import re
 from pathlib import Path
-from xmltodict import parse
+
+import asyncio
+import platform
+from dataclasses import dataclass
+from glob import glob
 from subprocess import CalledProcessError
 
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionInfo
 from jetbrains_nix_updater.ides import Ide
-from jetbrains_nix_updater.update_src_maven import (
-    get_maven_deps_for_ide,
-    ensure_is_list,
-)
 from jetbrains_nix_updater.util import replace_blocks, run_command, convert_hash_to_sri
 
 
-def jar_repositories(root_path: Path) -> list[str]:
-    repositories = []
-    file_contents = parse(open(root_path / ".idea" / "jarRepositories.xml").read())
-    component = file_contents["project"]["component"]
-    if component["@name"] != "RemoteRepositoriesConfiguration":
-        return repositories
-    options = component["remote-repository"]
-    for option in ensure_is_list(options):
-        for item in option["option"]:
-            if item["@name"] == "url":
-                repositories.append(
-                    # Remove protocol and cache-redirector server, we only want the original URL. We try both the original
-                    # URL and the URL via the cache-redirector for download in build.nix
-                    re.sub(r"^https?://", "", item["@value"]).removeprefix(
-                        "cache-redirector.jetbrains.com/"
-                    )
-                )
-
-    return repositories
-
-
-def kotlin_jps_plugin_info(root_path: Path) -> tuple[str, str]:
-    file_contents = parse(open(root_path / ".idea" / "kotlinc.xml").read())
-    components = file_contents["project"]["component"]
-    for component in components:
-        if component["@name"] != "KotlinJpsPluginSettings":
-            continue
-
-        option = component["option"]
-        version = option["@value"]
-
-        print(f"[*] Prefetching Kotlin JPS Plugin version {version}...")
-        prefetch = run_command(
-            [
-                "nix-prefetch-url",
-                "--type",
-                "sha256",
-                f"https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/{version}/kotlin-jps-plugin-classpath-{version}.jar",
-            ]
-        )
-
-        return (version, convert_hash_to_sri(prefetch))
-
-
-def requested_kotlinc_version(root_path: Path) -> str:
-    file_contents = parse(open(root_path / ".idea" / "kotlinc.xml").read())
-    components = file_contents["project"]["component"]
-    for component in components:
-        if component["@name"] != "KotlinJpsPluginSettings":
-            continue
-
-        option = component["option"]
-        version = option["@value"]
-
-        return version
-
-
-def prefetch_intellij_community(variant: str, version: str) -> tuple[str, Path]:
+async def prefetch_intellij_community(variant: str, version: str) -> tuple[str, Path]:
     print("[*] Prefetching IntelliJ community source code...")
-    prefetch = run_command(
+    prefetch = await run_command(
         [
             "nix-prefetch-url",
             "--print-path",
@@ -89,15 +30,15 @@ def prefetch_intellij_community(variant: str, version: str) -> tuple[str, Path]:
     )
     parts = prefetch.split()
 
-    hash = convert_hash_to_sri(parts[0])
+    hash = await convert_hash_to_sri(parts[0])
     out_path = parts[1]
 
-    return (hash, Path(out_path))
+    return hash, Path(out_path)
 
 
-def prefetch_android(variant: str, version: str) -> str:
+async def prefetch_android(variant: str, version: str) -> str:
     print("[*] Prefetching Android plugin source code...")
-    prefetch = run_command(
+    prefetch = await run_command(
         [
             "nix-prefetch-url",
             "--unpack",
@@ -108,20 +49,20 @@ def prefetch_android(variant: str, version: str) -> str:
             f"https://github.com/jetbrains/android/archive/{variant}/{version}.tar.gz",
         ]
     )
-    return convert_hash_to_sri(prefetch)
+    return await convert_hash_to_sri(prefetch)
 
 
-def generate_restarter_hash(config: UpdaterConfig, root_path: Path) -> str:
+async def generate_restarter_hash(config: UpdaterConfig, ij_root_path: Path) -> str:
     print("[*] Generating restarter Cargo hash...")
-    root_name = root_path.name
-    return run_command(
+    root_name = ij_root_path.name
+    return await run_command(
         [
             "nurl",
             "--expr",
             f'''
         (import {config.nixpkgs_root} {{}}).rustPlatform.buildRustPackage {{
             name = "restarter";
-            src = {root_path};
+            src = {ij_root_path};
             sourceRoot = "{root_name}/native/restarter";
             cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
         }}
@@ -130,57 +71,187 @@ def generate_restarter_hash(config: UpdaterConfig, root_path: Path) -> str:
     )
 
 
-def generate_jps_hash(config: UpdaterConfig, root_path: Path) -> str:
-    print("[*] Generating jps repo hash...")
-    jps_repo_nix = config.jetbrains_root / "source" / "jps_repo.nix"
-    return run_command(
+def get_bazel_version(ij_root_path: Path) -> tuple[str, str]:
+    with open(ij_root_path.joinpath(".bazelversion"), "r") as f:
+        version_string = f.read()
+    bazel_base_version, bazel_patches_version = version_string.removeprefix(
+        "JetBrains/"
+    ).split("-", 1)
+    print(
+        f"[i] Detected Bazel version: {bazel_base_version} - JetBrains patches: {bazel_patches_version}"
+    )
+    return bazel_base_version, bazel_patches_version
+
+
+async def prefetch_bazel_src(bazel_base_version: str) -> str:
+    print(f"[*] Prefetching Bazel {bazel_base_version} source...")
+    prefetch = await run_command(
+        [
+            "nix-prefetch-url",
+            "--unpack",
+            "--name",
+            "source",
+            "--type",
+            "sha256",
+            f"https://github.com/bazelbuild/bazel/releases/download/{bazel_base_version}/bazel-{bazel_base_version}-dist.zip",
+        ]
+    )
+    return await convert_hash_to_sri(prefetch)
+
+
+async def prefetch_jb_bazel_patches_src(
+    bazel_base_version: str, bazel_patches_version: str
+) -> tuple[str, Path]:
+    tag = f"{bazel_base_version}-{bazel_patches_version}"
+    print(f"[*] Prefetching JetBrains Bazel patches {tag} source...")
+    prefetch = await run_command(
+        [
+            "nix-prefetch-url",
+            "--print-path",
+            "--unpack",
+            "--name",
+            "source",
+            "--type",
+            "sha256",
+            f"https://github.com/jetbrains/bazel/archive/{tag}/{tag}.tar.gz",
+        ]
+    )
+    parts = prefetch.split()
+
+    hash = await convert_hash_to_sri(parts[0])
+    out_path = parts[1]
+
+    return hash, Path(out_path)
+
+
+def get_jb_bazel_patches_files(patches_outpath: Path) -> list[str]:
+    # These patches are known to cause issues and are not relevant for the build using Nix, so we skip them
+    SKIP_PATCHES = ["0015-Allow-platform-specific-startup-bazelrc-flags.patch"]
+
+    patches_dir = patches_outpath.joinpath("patches")
+    all_patches = (Path(p) for p in glob(str(patches_dir.joinpath("*.patch"))))
+    return sorted([p.name for p in all_patches if p.name not in SKIP_PATCHES])
+
+
+async def latest_commit_sha(repo_url, ref="main"):
+    out = await run_command(["git", "ls-remote", repo_url, ref])
+    return out.split()[0]
+
+
+async def get_latest_bazel_registry() -> tuple[str, str]:
+    print(f"[*] Getting latest Bazel repo commit...")
+    commit = await latest_commit_sha(
+        "https://github.com/bazelbuild/bazel-central-registry"
+    )
+    print(f"[*] Prefetching Bazel repo commit {commit}...")
+    prefetch = await run_command(
+        [
+            "nix-prefetch-url",
+            "--unpack",
+            "--name",
+            "source",
+            "--type",
+            "sha256",
+            f"https://github.com/bazelbuild/bazel-central-registry/archive/{commit}/{commit}.tar.gz",
+        ]
+    )
+    return commit, await convert_hash_to_sri(prefetch)
+
+
+@dataclass(slots=True)
+class BazelConfig:
+    base_version: str
+    patches_version: str
+    base_hash: str
+    patches_hash: str
+    patches_names: list[str]
+    registry_rev: str
+    registry_hash: str
+
+
+async def get_bazel_config(intellij_outpath: Path) -> BazelConfig:
+    base_version, patches_version = get_bazel_version(intellij_outpath)
+
+    (
+        base_hash,
+        (patches_hash, patches_outpath),
+        (registry_rev, registry_hash),
+    ) = await asyncio.gather(
+        prefetch_bazel_src(base_version),
+        prefetch_jb_bazel_patches_src(base_version, patches_version),
+        get_latest_bazel_registry(),
+    )
+
+    patches_names = get_jb_bazel_patches_files(patches_outpath)
+    return BazelConfig(
+        base_version=base_version,
+        patches_version=patches_version,
+        base_hash=base_hash,
+        patches_hash=patches_hash,
+        patches_names=patches_names,
+        registry_rev=registry_rev,
+        registry_hash=registry_hash,
+    )
+
+
+async def prebuild_repo_cache(
+    config: UpdaterConfig,
+    system: str,
+    machine: str,
+    ide_name: str,
+    drv_path: Path,
+    placeholder_hash: str,
+):
+    if system != platform.system() or machine != platform.machine():
+        print(
+            f"[!] Skipping repoCacheFODHashes generation for {machine}-{system.lower()}: can not build - please update manually."
+        )
+        return
+
+    print(
+        f"[*] Generating repoCacheFODHash for {machine}-{system.lower()}: this can take a long time"
+    )
+    hash = await run_command(
         [
             "nurl",
             "--expr",
-            f"""
-        (import {config.nixpkgs_root} {{}}).callPackage {jps_repo_nix} {{
-            jbr = (import {config.nixpkgs_root} {{}}).jetbrains.jdk-no-jcef;
-            src = {root_path};
-            jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-        }}
-    """,
+            f'(import {config.nixpkgs_root} {{}}).jetbrains."{ide_name}".src.bazelRepoCache',
         ]
     )
 
+    with open(drv_path, "r") as file:
+        drv_content = file.read()
+    drv_content = drv_content.replace(placeholder_hash, hash)
+    with open(drv_path, "w") as file:
+        file.write(drv_content)
 
-def maven_out_path(jb_root: Path, name: str) -> Path:
-    return jb_root / "source" / f"{name}_maven_artefacts.json"
 
-
-def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
+async def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
     variant = ide.name.removesuffix("-oss")
     try:
-        intellij_hash, intellij_outpath = prefetch_intellij_community(
+        intellij_hash, intellij_outpath = await prefetch_intellij_community(
             variant, info.version
         )
-        android_hash = prefetch_android(variant, info.version)
     except CalledProcessError:
         print(
             f"[!] Unable to fetch sources for version {info.version}. "
             f"This probably means, that JetBrains has not published a source release yet for this version. "
-            f"Check: https://github.com/JetBrains/intellij-community/releases and https://github.com/JetBrains/android/tags",
+            f"Check: https://github.com/JetBrains/intellij-community/releases",
             file=sys.stderr,
         )
         print(f"[!] Skipping update of {ide.name}.", file=sys.stderr)
         return False
-    jps_hash = generate_jps_hash(config, intellij_outpath)
-    restarter_hash = generate_restarter_hash(config, intellij_outpath)
-    repositories = jar_repositories(intellij_outpath)
-    kjps_plugin_version, kjps_plugin_hash = kotlin_jps_plugin_info(intellij_outpath)
-    kotlinc_version = requested_kotlinc_version(intellij_outpath)
-    print(
-        f"[i] Prefetched IDEA Open Source requested Kotlin compiler {kotlinc_version}"
+
+    android_hash, restarter_hash, bazel_config = await asyncio.gather(
+        prefetch_android(variant, info.version),
+        generate_restarter_hash(config, intellij_outpath),
+        get_bazel_config(intellij_outpath),
     )
 
-    repositories_nix = " ".join(f'"{x}"' for x in repositories)
+    DUMMY_HASH_X86_64_LINUX = f"sha256-{'0' * 43}"
 
     try:
-        replace_blocks(
+        await replace_blocks(
             config,
             ide.drv_path,
             [
@@ -192,15 +263,26 @@ def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
                         buildType = "{variant}";
                         ideaHash = "{intellij_hash}";
                         androidHash = "{android_hash}";
-                        jpsHash = "{jps_hash}";
                         restarterHash = "{restarter_hash}";
-                        mvnDeps = ../source/{variant}_maven_artefacts.json;
-                        repositories = [
-                            {repositories_nix}
-                        ];
-                        kotlin-jps-plugin = {{
-                            version = "{kjps_plugin_version}";
-                            hash = "{kjps_plugin_hash}";
+                        bazelConfig = {{
+                            base = {{
+                                version = "{bazel_config.base_version}";
+                                hash = "{bazel_config.base_hash}";
+                            }};
+                            jbPatches = {{
+                                version = "{bazel_config.patches_version}";
+                                hash = "{bazel_config.patches_hash}";
+                                names = [
+                                    {" ".join(f'"{x}"' for x in bazel_config.patches_names)}
+                                ];
+                            }};
+                            registry = {{
+                                rev = "{bazel_config.registry_rev}";
+                                hash = "{bazel_config.registry_hash}";
+                            }};
+                            repoCacheFODHashes = {{
+                                x86_64-linux = "{DUMMY_HASH_X86_64_LINUX}";
+                            }};
                         }};
                     """,
                 )
@@ -210,10 +292,9 @@ def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
         print(f"[!] Writing update info to file failed: {e}", file=sys.stderr)
         return False
 
-    if not config.no_maven_deps:
-        print("[*] Collecting maven hashes")
-        maven_hashes = get_maven_deps_for_ide(config, ide)
-        with open(maven_out_path(config.jetbrains_root, variant), "w") as f:
-            json.dump(maven_hashes, f, indent=4)
-            f.write("\n")
+    # Refresh vendor FOD hash
+    await prebuild_repo_cache(
+        config, "Linux", "x86_64", ide.name, ide.drv_path, DUMMY_HASH_X86_64_LINUX
+    )
+
     return True
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
deleted file mode 100644
index 9213a0685068..000000000000
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src_maven.py
+++ /dev/null
@@ -1,112 +0,0 @@
-import bisect
-import os
-from pathlib import Path
-from tempfile import TemporaryDirectory
-from urllib.parse import urlparse
-from xmltodict import parse
-
-from jetbrains_nix_updater.config import UpdaterConfig
-from jetbrains_nix_updater.ides import Ide
-from jetbrains_nix_updater.util import ensure_is_list, run_command
-
-
-def add_entries(sources, targets, hashes):
-    for artefact in sources:
-        target = None
-        base_jar_name = os.path.basename(urlparse(artefact["@url"]).path)
-        for candidate in targets:
-            if candidate["@url"].endswith(base_jar_name + "!/"):
-                target = candidate
-                break
-        if target is None:
-            raise ValueError(f"Did not find target for source {artefact}")
-
-        url = artefact["@url"].removeprefix("file://$MAVEN_REPOSITORY$/")
-        if url == artefact["@url"]:
-            raise ValueError(f"Unexpected artefact URL {url}")
-
-        path = (
-            target["@url"].removeprefix("jar://$MAVEN_REPOSITORY$/").removesuffix("!/")
-        )
-        if path == target["@url"]:
-            raise ValueError(f"Unexpected target path {path}")
-
-        bisect.insort(hashes, {"url": url, "hash": artefact["sha256sum"], "path": path}, key=lambda e: e["url"])
-
-
-def add_libraries(
-    root_path: str, hashes: list[dict[str, str]], projects_to_process: list[str]
-):
-    library_paths = os.listdir(root_path + "/libraries/")
-    for path in library_paths:
-        file_contents = parse(open(root_path + "/libraries/" + path).read())
-        if "properties" not in file_contents["component"]["library"]:
-            continue
-        sources = ensure_is_list(
-            file_contents["component"]["library"]["properties"]["verification"][
-                "artifact"
-            ]
-        )
-        targets = ensure_is_list(
-            file_contents["component"]["library"]["CLASSES"]["root"]
-        )
-        add_entries(sources, targets, hashes)
-
-    modules_xml = parse(open(root_path + "/modules.xml").read())
-    for module in modules_xml["project"]["component"]["modules"]["module"]:
-        projects_to_process.append(module["@filepath"])
-
-
-def add_iml(path: str, hashes: list[dict[str, str]], projects_to_process: list[str]):
-    try:
-        contents = parse(open(path).read())
-    except FileNotFoundError:
-        print(
-            f"Warning: path {path} does not exist (did you forget the android directory?)"
-        )
-        return
-    for manager in ensure_is_list(contents["module"]["component"]):
-        if manager["@name"] != "NewModuleRootManager":
-            continue
-
-        for entry in manager["orderEntry"]:
-            if (
-                type(entry) != dict
-                or entry["@type"] != "module-library"
-                or "properties" not in entry["library"]
-            ):
-                continue
-
-            sources = ensure_is_list(
-                entry["library"]["properties"]["verification"]["artifact"]
-            )
-            targets = ensure_is_list(entry["library"]["CLASSES"]["root"])
-            add_entries(sources, targets, hashes)
-
-
-def get_maven_deps_for_ide(config: UpdaterConfig, ide: Ide) -> list[dict]:
-    with TemporaryDirectory() as tmp_dir:
-        root_path = Path(tmp_dir) / "result"
-        run_command(
-            [
-                "nix-build",
-                "--out-link",
-                root_path,
-                "--attr",
-                f"jetbrains.{ide.name}.src.src",
-            ],
-            cwd=config.nixpkgs_root,
-        )
-
-        file_hashes = []
-        projects_to_process: list[str] = [str(root_path / ".idea")]
-
-        while projects_to_process:
-            elem = projects_to_process.pop()
-            elem = elem.replace("$PROJECT_DIR$", str(root_path))
-            if elem.endswith(".iml"):
-                add_iml(elem, file_hashes, projects_to_process)
-            else:
-                add_libraries(elem, file_hashes, projects_to_process)
-
-        return file_hashes
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
index 69a23a5a7263..23e078583727 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
@@ -1,18 +1,48 @@
-from typing import Iterable
+import asyncio
+import io
+from subprocess import PIPE, CalledProcessError, CompletedProcess
+from typing import Iterable, TypeVar, AsyncGenerator
 
-import subprocess
 from pathlib import Path
 
 from jetbrains_nix_updater.config import UpdaterConfig
 
 
-def run_command(cmd: list[str], **kwargs) -> str:
-    result = subprocess.run(cmd, capture_output=True, check=True, text=True, **kwargs)
+# based on https://github.com/vgavro/asyncio-subprocess-run/blob/main/asyncio_subprocess_run.py,
+# Copyright (c) 2021 Victor Gavro, licensed under MIT
+async def run(cmd, *, cwd=None):
+    def _maybe_text(data):
+        if data is not None:
+            return io.TextIOWrapper(io.BytesIO(data)).read()
+        return data
+
+    proc = await asyncio.create_subprocess_exec(
+        *cmd, stdin=PIPE, stdout=PIPE, stderr=PIPE, cwd=cwd
+    )
+
+    try:
+        stdout, stderr = await asyncio.create_task(proc.communicate())
+    except asyncio.CancelledError:
+        proc.kill()
+        raise
+
+    if proc.returncode != 0:
+        raise CalledProcessError(
+            proc.returncode, cmd, _maybe_text(stdout), _maybe_text(stderr)
+        )
+
+    return CompletedProcess(
+        cmd, proc.returncode, _maybe_text(stdout), _maybe_text(stderr)
+    )
+
+
+async def run_command(cmd: list[str], *, cwd=None) -> str:
+    result = await run(cmd, cwd=cwd)
     return result.stdout.strip()
 
 
-def convert_hash_to_sri(base32: str) -> str:
-    return run_command(["nix-hash", "--to-sri", "--type", "sha256", base32])
+async def convert_hash_to_sri(base32: str) -> str:
+    return await run_command(["nix-hash", "--to-sri", "--type", "sha256", base32])
 
 
 def ensure_is_list(x):
@@ -25,7 +55,7 @@ def one_or_more(x):
     return x if isinstance(x, list) else [x]
 
 
-def replace_blocks(
+async def replace_blocks(
     config: UpdaterConfig, file: Path, blocks: Iterable[tuple[str, str]]
 ):
     """
@@ -76,7 +106,17 @@ def replace_blocks(
     with open(file, "w") as f:
         f.writelines(lines)
 
-    run_command(
+    await run_command(
         ["nix-shell", "--run", f"treefmt --no-cache {file.absolute()}"],
         cwd=config.nixpkgs_root,
     )
+
+
+T = TypeVar("T")
+
+
+async def async_gen_to_list(gen: AsyncGenerator[T]) -> list[T]:
+    out = []
+    async for item in gen:
+        out.append(item)
+    return out
diff --git a/pkgs/applications/editors/jetbrains/updater/main.py b/pkgs/applications/editors/jetbrains/updater/main.py
index 7a0ca904d396..060d555489f4 100755
--- a/pkgs/applications/editors/jetbrains/updater/main.py
+++ b/pkgs/applications/editors/jetbrains/updater/main.py
@@ -3,6 +3,7 @@
 import sys
 
 import argparse
+import asyncio
 import json
 
 from jetbrains_nix_updater.config import UpdaterConfig
@@ -10,9 +11,10 @@ from jetbrains_nix_updater.fetcher import VersionFetcher
 from jetbrains_nix_updater.ides import get_single_ide, get_all_ides
 from jetbrains_nix_updater.update_bin import run_bin_update
 from jetbrains_nix_updater.update_src import run_src_update
+from jetbrains_nix_updater.util import async_gen_to_list
 
 
-def main():
+async def main():
     parser = argparse.ArgumentParser()
     parser.add_argument(
         "ide",
@@ -29,11 +31,6 @@ def main():
     parser.add_argument(
         "--no-src", action="store_true", help="do not update source IDEs"
     )
-    parser.add_argument(
-        "--no-maven-deps",
-        action="store_true",
-        help="do not update maven dependencies for source IDEs",
-    )
     parser.add_argument(
         "--old-version",
         type=str,
@@ -50,9 +47,9 @@ def main():
     version_fetcher = VersionFetcher()
 
     ides_to_run_for = (
-        [get_single_ide(update_info, config.jetbrains_root, config.ide)]
+        [await get_single_ide(update_info, config.jetbrains_root, config.ide)]
         if config.ide is not None
-        else list(get_all_ides(update_info, config.jetbrains_root))
+        else await async_gen_to_list(get_all_ides(update_info, config.jetbrains_root))
     )
 
     print(f"[.] found IDEs to update: {', '.join(ide.name for ide in ides_to_run_for)}")
@@ -78,11 +75,11 @@ def main():
                 return
 
             if ide.is_source:
-                success &= run_src_update(ide, info, config)
+                success &= await run_src_update(ide, info, config)
             else:
-                success &= run_bin_update(ide, info, config)
+                success &= await run_bin_update(ide, info, config)
     exit(0 if success else 1)
 
 
 if __name__ == "__main__":
-    main()
+    asyncio.run(main())
