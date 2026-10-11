From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.updater: write json files instead of editing nix
Date: Sun, 11 Oct 2026 23:16:27 +0000
Message-ID: <573007.patch.29acd99b7c56@nixpkgs.nixlore.dev>
In-Reply-To: <573007@nixpkgs.nixlore.dev>
References: <573007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573007/commits/29acd99b7c56508299b5ba2aced74223623c88a6
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplify the updater's model by writing all generated values into JSON
files. Drop the `replace_blocks` comment-marker system.

Leaf packages can import the generated values using `lib.importJSON`,
or in the case of `maven_artifacts.json` can continue delegating to
`mkJetBrainsSource`.

OpenCode was used to migrate leaf-package values into JSON files.
I verified the JSON values match the existing values, and the changes do
not cause package rebuilds.

Assisted-by: OpenCode (big-pickle)
---
 pkgs/applications/editors/jetbrains/readme.md | 11 +--
 .../updater/jetbrains_nix_updater/ides.py     |  4 --
 .../jetbrains_nix_updater/update_bin.py       | 49 +++++--------
 .../jetbrains_nix_updater/update_src.py       | 62 ++++++----------
 .../updater/jetbrains_nix_updater/util.py     | 71 +------------------
 pkgs/by-name/cl/clion/package.nix             | 27 ++-----
 pkgs/by-name/cl/clion/version.json            | 18 +++++
 pkgs/by-name/da/datagrip/package.nix          | 27 ++-----
 pkgs/by-name/da/datagrip/version.json         | 18 +++++
 pkgs/by-name/da/dataspell/package.nix         | 27 ++-----
 pkgs/by-name/da/dataspell/version.json        | 18 +++++
 pkgs/by-name/go/goland/package.nix            | 27 ++-----
 pkgs/by-name/go/goland/version.json           | 18 +++++
 pkgs/by-name/in/intellij-idea-oss/package.nix | 34 ++-------
 .../in/intellij-idea-oss/source_args.json     | 25 +++++++
 pkgs/by-name/in/intellij-idea/package.nix     | 27 ++-----
 pkgs/by-name/in/intellij-idea/version.json    | 18 +++++
 pkgs/by-name/je/jetbrains-gateway/package.nix | 27 ++-----
 .../by-name/je/jetbrains-gateway/version.json | 18 +++++
 pkgs/by-name/je/jetbrains-mps/package.nix     | 27 ++-----
 pkgs/by-name/je/jetbrains-mps/version.json    | 18 +++++
 pkgs/by-name/ph/phpstorm/package.nix          | 27 ++-----
 pkgs/by-name/ph/phpstorm/version.json         | 18 +++++
 pkgs/by-name/py/pycharm-oss/package.nix       | 34 ++-------
 pkgs/by-name/py/pycharm-oss/source_args.json  | 25 +++++++
 pkgs/by-name/py/pycharm/package.nix           | 27 ++-----
 pkgs/by-name/py/pycharm/version.json          | 18 +++++
 pkgs/by-name/ri/rider/package.nix             | 27 ++-----
 pkgs/by-name/ri/rider/version.json            | 18 +++++
 pkgs/by-name/ru/ruby-mine/package.nix         | 27 ++-----
 pkgs/by-name/ru/ruby-mine/version.json        | 18 +++++
 pkgs/by-name/ru/rust-rover/package.nix        | 27 ++-----
 pkgs/by-name/ru/rust-rover/version.json       | 18 +++++
 pkgs/by-name/we/webstorm/package.nix          | 27 ++-----
 pkgs/by-name/we/webstorm/version.json         | 18 +++++
 35 files changed, 394 insertions(+), 506 deletions(-)
 create mode 100644 pkgs/by-name/cl/clion/version.json
 create mode 100644 pkgs/by-name/da/datagrip/version.json
 create mode 100644 pkgs/by-name/da/dataspell/version.json
 create mode 100644 pkgs/by-name/go/goland/version.json
 create mode 100644 pkgs/by-name/in/intellij-idea-oss/source_args.json
 create mode 100644 pkgs/by-name/in/intellij-idea/version.json
 create mode 100644 pkgs/by-name/je/jetbrains-gateway/version.json
 create mode 100644 pkgs/by-name/je/jetbrains-mps/version.json
 create mode 100644 pkgs/by-name/ph/phpstorm/version.json
 create mode 100644 pkgs/by-name/py/pycharm-oss/source_args.json
 create mode 100644 pkgs/by-name/py/pycharm/version.json
 create mode 100644 pkgs/by-name/ri/rider/version.json
 create mode 100644 pkgs/by-name/ru/ruby-mine/version.json
 create mode 100644 pkgs/by-name/ru/rust-rover/version.json
 create mode 100644 pkgs/by-name/we/webstorm/version.json

diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 87a07e3c7df3..5655ec89bd48 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -65,12 +65,13 @@ fetchurl {
    - The IDEs have `passthru.updateScript` set up to run `./updater/main.py`.
      The script then uses the `UPDATE_NIX_*` environment variables as documented.
 
-To keep things simple, the update script will search for the following markers and may replace any content between them:
-- `update-script-start: urls` / `update-script-end: urls`: URLs for binary IDEs
-- `update-script-start: version` / `update-script-end: version`: Version and build number for binary IDEs
-- `update-script-start: source-args` / `update-script-end: source-args`: Arguments for `mkJetBrainsSource` for source IDEs.
+To keep things simple, the update script generates files within the package directory:
+- `version.json`: version information for binary packages, and `urls` for the package source.
+- `source_args.json`: arguments to pass to `mkJetBrainsSource` in source packages.
+- `maven_artefacts.json`: maven artefacts used by source packages.
 
-Any comments or other manual changes between these markers will be removed when the script runs.
+Packages are responsible for importing these files, using `lib.importJSON`.
+Other than `maven_artefacts.json`, which is passed directly to `mkJetBrainsSource` as `mvnDeps`.
 
 ## How to add an IDE:
  - Add a new derivation in `/pkgs/by-name/...`
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
index 7f59f2efd741..c34b2050222f 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
@@ -20,10 +20,6 @@ class Ide:
     package_dir: Path
     update_info: UpdateInfo | None
 
-    @property
-    def drv_path(self) -> Path:
-        return self.package_dir / "package.nix"
-
     @cached_property
     def is_source(self) -> bool:
         return self.name.endswith("-oss")
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
index de78f571f96f..3a6efa1aaf19 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
@@ -1,41 +1,24 @@
-import sys
+import json
 
 from jetbrains_nix_updater.config import UpdaterConfig
 from jetbrains_nix_updater.fetcher import VersionInfo
 from jetbrains_nix_updater.ides import Ide
-from jetbrains_nix_updater.util import UpdateScriptBlockException, replace_blocks
 
 
 def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
-    urls_nix = ""
-    for system, url in info.urls.items():
-        urls_nix += f"""
-        {system} = {{
-          url = "{url.url}";
-          hash = "{url.sri_hash}";
-        }};"""
+    version_info_path = ide.package_dir / "version.json"
+    version_info = {
+        "version": info.version,
+        "buildNumber": info.build_number,
+        "urls": {
+            system: {"url": url.url, "hash": url.sri_hash}
+            for system, url in info.urls.items()
+            if url
+        },
+    }
 
-    try:
-        replace_blocks(
-            config,
-            ide.drv_path,
-            [
-                (
-                    "version",
-                    f"""
-                        version = "{info.version}";
-                        buildNumber = "{info.build_number}";
-                    """,
-                ),
-                (
-                    "urls",
-                    f"""
-                        urls = {{{urls_nix}}};
-                    """,
-                ),
-            ],
-        )
-        return True
-    except UpdateScriptBlockException as e:
-        print(f"[!] Writing update info to file failed: {e}", file=sys.stderr)
-        return False
+    if not config.dry_run:
+        with version_info_path.open("w") as f:
+            json.dump(version_info, f, indent=2)
+            f.write("\n")
+    return True
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
index 6aee457c53d3..f496050cf51d 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
@@ -13,12 +13,7 @@ from jetbrains_nix_updater.update_src_maven import (
     ensure_is_list,
     get_maven_deps_for_ide,
 )
-from jetbrains_nix_updater.util import (
-    UpdateScriptBlockException,
-    convert_hash_to_sri,
-    replace_blocks,
-    run_command,
-)
+from jetbrains_nix_updater.util import convert_hash_to_sri, run_command
 
 
 class InvalidMetadataException(Exception):
@@ -194,38 +189,27 @@ def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
         f"[i] Prefetched IDEA Open Source requested Kotlin compiler {kotlinc_version}"
     )
 
-    repositories_nix = " ".join(f'"{x}"' for x in repositories)
-
-    try:
-        replace_blocks(
-            config,
-            ide.drv_path,
-            [
-                (
-                    "source-args",
-                    f"""
-                        version = "{info.version}";
-                        buildNumber = "{info.build_number}";
-                        buildType = "{variant}";
-                        ideaHash = "{intellij_hash}";
-                        androidHash = "{android_hash}";
-                        jpsHash = "{jps_hash}";
-                        restarterHash = "{restarter_hash}";
-                        mvnDeps = ./maven_artefacts.json;
-                        repositories = [
-                            {repositories_nix}
-                        ];
-                        kotlin-jps-plugin = {{
-                            version = "{kjps_plugin_version}";
-                            hash = "{kjps_plugin_hash}";
-                        }};
-                    """,
-                )
-            ],
-        )
-    except UpdateScriptBlockException as e:
-        print(f"[!] Writing update info to file failed: {e}", file=sys.stderr)
-        return False
+    source_args_path = ide.package_dir / "source_args.json"
+    source_args = {
+        "version": info.version,
+        "buildNumber": info.build_number,
+        "buildType": variant,
+        "ideaHash": intellij_hash,
+        "androidHash": android_hash,
+        "jpsHash": jps_hash,
+        "restarterHash": restarter_hash,
+        "repositories": repositories,
+        "kotlin-jps-plugin": {
+            "version": kjps_plugin_version,
+            "hash": kjps_plugin_hash,
+        },
+    }
+
+    print(f"[*] Writing mkJetBrainsSource args to {source_args_path}")
+    if not config.dry_run:
+        with source_args_path.open("w") as f:
+            json.dump(source_args, f, indent=2)
+            f.write("\n")
 
     if not config.no_maven_deps:
         print("[*] Collecting maven hashes")
@@ -235,7 +219,7 @@ def run_src_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
             assert maven_out_path.parent.exists()
             print(f"[D] --dry-run: {maven_out_path} not modified", file=sys.stderr)
         else:
-            with open(maven_out_path, "w") as f:
+            with maven_out_path.open("w") as f:
                 json.dump(maven_hashes, f, indent=4)
                 f.write("\n")
     return True
diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
index 685247f2761a..72a5833f6338 100644
--- a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
+++ b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
@@ -1,14 +1,6 @@
 import subprocess
-import sys
-from collections.abc import Iterable, Sequence
+from collections.abc import Sequence
 from os import PathLike
-from pathlib import Path
-
-from jetbrains_nix_updater.config import UpdaterConfig
-
-
-class UpdateScriptBlockException(Exception):
-    "Raised when an update-script-{start,end} block is malformed"
 
 
 def run_command(
@@ -31,64 +23,3 @@ def ensure_is_list(x):
 
 def one_or_more(x):
     return x if isinstance(x, list) else [x]
-
-
-def replace_blocks(
-    config: UpdaterConfig, file: Path, blocks: Iterable[tuple[str, str]]
-):
-    """
-    Replace placeholder blocks in a nix file.
-
-    The blocks must be enclosed  in the `file` with lines
-    `# update-script-start: XXX` and `# update-script-end: XXX`,
-    where these lines must only contain that string and optionally any
-    number of leading and trailing whitespaces. `XXX` in this example is the
-    identifier of the block.
-
-    The lines between these markers are replaced with the content of the block.
-    The content is stripped of trailin and leading lines containing only whitespaces first.
-
-    The file is formatted with `nixfmt` after saving.
-    """
-    with open(file, "r") as f:
-        lines = f.readlines()
-
-    if config.dry_run:
-        print(f"[D] --dry-run: {file} not modified", file=sys.stderr)
-        return
-
-    for name, block in blocks:
-        old_lines = lines
-        lines = []
-        have_found_start = False
-        have_found_end = False
-        for line in old_lines:
-            if not have_found_start and line.lstrip().startswith(
-                f"# update-script-start: {name}"
-            ):
-                have_found_start = True
-                lines.append(line)
-            elif have_found_start and line.lstrip().startswith(
-                f"# update-script-end: {name}"
-            ):
-                for replacement_line in block.splitlines(True):
-                    if replacement_line.rstrip("\n") == "":
-                        # Skip empty lines in replacement
-                        continue
-                    lines.append(replacement_line)
-                have_found_end = True
-                lines.append(line)
-            elif not have_found_start or have_found_end:
-                lines.append(line)
-        if not have_found_start or not have_found_end:
-            raise UpdateScriptBlockException(
-                f"Either start or end marker for `{name}` block missing in `{file}`"
-            )
-
-    with open(file, "w") as f:
-        f.writelines(lines)
-
-    run_command(
-        ["nix-shell", "--run", f"treefmt --no-cache {file.absolute()}"],
-        cwd=config.nixpkgs_root,
-    )
diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 972213c543c8..2899c0af1753 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -18,38 +18,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1.tar.gz";
-      hash = "sha256-3/SNgt6bpr0aIQWmTJnvkgftdZE0M5wcE/LDS1Hk4R0=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-IG2U2v9mTk+GCbB9jJVoX5hKju37+DfqRiMtxu8b8bo=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-nkkJ80rc1bApEBMZT0ZjZQcnhkzAG3i1p9GhQUA4gT4=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 (jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "clion";
 
   wmClass = "jetbrains-clion";
   product = "CLion";
 
-  # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.321";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/cl/clion/version.json b/pkgs/by-name/cl/clion/version.json
new file mode 100644
index 000000000000..7f9dc656c0ff
--- /dev/null
+++ b/pkgs/by-name/cl/clion/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.0.1",
+  "buildNumber": "262.8665.321",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.0.1.tar.gz",
+      "hash": "sha256-3/SNgt6bpr0aIQWmTJnvkgftdZE0M5wcE/LDS1Hk4R0="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.tar.gz",
+      "hash": "sha256-IG2U2v9mTk+GCbB9jJVoX5hKju37+DfqRiMtxu8b8bo="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.dmg",
+      "hash": "sha256-nkkJ80rc1bApEBMZT0ZjZQcnhkzAG3i1p9GhQUA4gT4="
+    }
+  }
+}
diff --git a/pkgs/by-name/da/datagrip/package.nix b/pkgs/by-name/da/datagrip/package.nix
index d040d2c2857c..cec9db397994 100644
--- a/pkgs/by-name/da/datagrip/package.nix
+++ b/pkgs/by-name/da/datagrip/package.nix
@@ -9,38 +9,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.2.tar.gz";
-      hash = "sha256-RyzXihbj7vmROdfByTmwkljqSHxdFcd+aa2GAA+Rrjs=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.2-aarch64.tar.gz";
-      hash = "sha256-wVkVg0SeB0cf5ad2mt5nsPPg98tbMbCXQPEoFWQdK6U=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.2-aarch64.dmg";
-      hash = "sha256-EdZcvRD7rU7hfR4tYZrmUCC/tLfdC1eX+UZ/5wFwqqE=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "datagrip";
 
   wmClass = "jetbrains-datagrip";
   product = "DataGrip";
 
-  # update-script-start: version
-  version = "2026.2.2";
-  buildNumber = "262.9437.70";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/da/datagrip/version.json b/pkgs/by-name/da/datagrip/version.json
new file mode 100644
index 000000000000..a0180ec0f054
--- /dev/null
+++ b/pkgs/by-name/da/datagrip/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.2",
+  "buildNumber": "262.9437.70",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.2.2.tar.gz",
+      "hash": "sha256-RyzXihbj7vmROdfByTmwkljqSHxdFcd+aa2GAA+Rrjs="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.2.2-aarch64.tar.gz",
+      "hash": "sha256-wVkVg0SeB0cf5ad2mt5nsPPg98tbMbCXQPEoFWQdK6U="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.2.2-aarch64.dmg",
+      "hash": "sha256-EdZcvRD7rU7hfR4tYZrmUCC/tLfdC1eX+UZ/5wFwqqE="
+    }
+  }
+}
diff --git a/pkgs/by-name/da/dataspell/package.nix b/pkgs/by-name/da/dataspell/package.nix
index a85e81876982..6ea082be19b7 100644
--- a/pkgs/by-name/da/dataspell/package.nix
+++ b/pkgs/by-name/da/dataspell/package.nix
@@ -12,38 +12,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.3.tar.gz";
-      hash = "sha256-57ExydRnfCiYCQj61Xo/omKAIbKZFykjqDSOuEdkgGg=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.3-aarch64.tar.gz";
-      hash = "sha256-bcgJWYryfh9vEf2xjemGEU15+SfZRMQxEivLh+PPoww=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/python/dataspell-2026.1.3-aarch64.dmg";
-      hash = "sha256-EFkZRmtvsdJB8QP4hn6mUrSTyNBIK7UUkn4N3m0jGtY=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "dataspell";
 
   wmClass = "jetbrains-dataspell";
   product = "DataSpell";
 
-  # update-script-start: version
-  version = "2026.1.3";
-  buildNumber = "261.26222.84";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/da/dataspell/version.json b/pkgs/by-name/da/dataspell/version.json
new file mode 100644
index 000000000000..483ce108935b
--- /dev/null
+++ b/pkgs/by-name/da/dataspell/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.1.3",
+  "buildNumber": "261.26222.84",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1.3.tar.gz",
+      "hash": "sha256-57ExydRnfCiYCQj61Xo/omKAIbKZFykjqDSOuEdkgGg="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1.3-aarch64.tar.gz",
+      "hash": "sha256-bcgJWYryfh9vEf2xjemGEU15+SfZRMQxEivLh+PPoww="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1.3-aarch64.dmg",
+      "hash": "sha256-EFkZRmtvsdJB8QP4hn6mUrSTyNBIK7UUkn4N3m0jGtY="
+    }
+  }
+}
diff --git a/pkgs/by-name/go/goland/package.nix b/pkgs/by-name/go/goland/package.nix
index b8d42d9d54b1..0999a73ced18 100644
--- a/pkgs/by-name/go/goland/package.nix
+++ b/pkgs/by-name/go/goland/package.nix
@@ -10,38 +10,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1.tar.gz";
-      hash = "sha256-ENJ699YXT798jpTQQVpFwTvlhvXbQlwQMQxE3zXxVHE=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.tar.gz";
-      hash = "sha256-JxQLaXRb5nOKWQ/ZrpBoDotiauahIZy+VuuqZnxYfy0=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.dmg";
-      hash = "sha256-xTTNC4J1rRHtR+wZkZsDQX1x+BdYbhHb6ehOh/ToCMY=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 (jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "goland";
 
   wmClass = "jetbrains-goland";
   product = "Goland";
 
-  # update-script-start: version
-  version = "2026.2.2.1";
-  buildNumber = "262.10315.160";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/go/goland/version.json b/pkgs/by-name/go/goland/version.json
new file mode 100644
index 000000000000..b96f61af6af2
--- /dev/null
+++ b/pkgs/by-name/go/goland/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.2.1",
+  "buildNumber": "262.10315.160",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/go/goland-2026.2.2.1.tar.gz",
+      "hash": "sha256-ENJ699YXT798jpTQQVpFwTvlhvXbQlwQMQxE3zXxVHE="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.tar.gz",
+      "hash": "sha256-JxQLaXRb5nOKWQ/ZrpBoDotiauahIZy+VuuqZnxYfy0="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.dmg",
+      "hash": "sha256-xTTNC4J1rRHtR+wZkZsDQX1x+BdYbhHb6ehOh/ToCMY="
+    }
+  }
+}
diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
index 8f038f3dd699..c86b1c9f6b9a 100644
--- a/pkgs/by-name/in/intellij-idea-oss/package.nix
+++ b/pkgs/by-name/in/intellij-idea-oss/package.nix
@@ -9,34 +9,12 @@
   # keep-sorted end
 }:
 let
-  src = jetbrains.mkJetBrainsSource {
-    # update-script-start: source-args
-    version = "2025.3.4";
-    buildNumber = "253.32098.37";
-    buildType = "idea";
-    ideaHash = "sha256-5rPaXIGOeWY9tcHRs5p376kgo4EbUtEltwcmNpPSsM8=";
-    androidHash = "sha256-uvoDTv/7RlyxRp1d9v2tN9IJkv9d1QEkZpp23hae84k=";
-    jpsHash = "sha256-iHpt926BDLNUwHRXvkqVgwlWiLo1qSZEaGeJcS0Fjmk=";
-    restarterHash = "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=";
-    mvnDeps = ./maven_artefacts.json;
-    repositories = [
-      "repo1.maven.org/maven2"
-      "packages.jetbrains.team/maven/p/ij/intellij-dependencies"
-      "dl.google.com/dl/android/maven2"
-      "download.jetbrains.com/teamcity-repository"
-      "packages.jetbrains.team/maven/p/grazi/grazie-platform-public"
-      "packages.jetbrains.team/maven/p/kpm/public"
-      "packages.jetbrains.team/maven/p/ki/maven"
-      "maven.pkg.jetbrains.space/public/p/compose/dev"
-      "packages.jetbrains.team/maven/p/amper/amper"
-      "packages.jetbrains.team/maven/p/kt/bootstrap"
-    ];
-    kotlin-jps-plugin = {
-      version = "2.2.20";
-      hash = "sha256-+jGghK2+yq+YFm5zT7ob+WTgTiJnHXAjDtlZjOzSISQ=";
-    };
-    # update-script-end: source-args
-  };
+  src = jetbrains.mkJetBrainsSource (
+    lib.importJSON ./source_args.json
+    // {
+      mvnDeps = ./maven_artefacts.json;
+    }
+  );
 in
 jetbrains.mkJetBrainsProduct {
   inherit src fsnotifier;
diff --git a/pkgs/by-name/in/intellij-idea-oss/source_args.json b/pkgs/by-name/in/intellij-idea-oss/source_args.json
new file mode 100644
index 000000000000..7890d9503c19
--- /dev/null
+++ b/pkgs/by-name/in/intellij-idea-oss/source_args.json
@@ -0,0 +1,25 @@
+{
+  "version": "2025.3.4",
+  "buildNumber": "253.32098.37",
+  "buildType": "idea",
+  "ideaHash": "sha256-5rPaXIGOeWY9tcHRs5p376kgo4EbUtEltwcmNpPSsM8=",
+  "androidHash": "sha256-uvoDTv/7RlyxRp1d9v2tN9IJkv9d1QEkZpp23hae84k=",
+  "jpsHash": "sha256-iHpt926BDLNUwHRXvkqVgwlWiLo1qSZEaGeJcS0Fjmk=",
+  "restarterHash": "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=",
+  "repositories": [
+    "repo1.maven.org/maven2",
+    "packages.jetbrains.team/maven/p/ij/intellij-dependencies",
+    "dl.google.com/dl/android/maven2",
+    "download.jetbrains.com/teamcity-repository",
+    "packages.jetbrains.team/maven/p/grazi/grazie-platform-public",
+    "packages.jetbrains.team/maven/p/kpm/public",
+    "packages.jetbrains.team/maven/p/ki/maven",
+    "maven.pkg.jetbrains.space/public/p/compose/dev",
+    "packages.jetbrains.team/maven/p/amper/amper",
+    "packages.jetbrains.team/maven/p/kt/bootstrap"
+  ],
+  "kotlin-jps-plugin": {
+    "version": "2.2.20",
+    "hash": "sha256-+jGghK2+yq+YFm5zT7ob+WTgTiJnHXAjDtlZjOzSISQ="
+  }
+}
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 21ddf6d8b2ab..1aa174138f8c 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -13,26 +13,12 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.3.tar.gz";
-      hash = "sha256-aHUciuTUlAclHNGX33lfvtkbb9yF0QxzxGSameSWqzc=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.3-aarch64.tar.gz";
-      hash = "sha256-hzKG3WQGlxojEYJ+3WbFYGDDRVgqSmsXdOOSUYOwLsU=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.3-aarch64.dmg";
-      hash = "sha256-qsPNxthEG5QFJHP+43qWeSQqNvSfYP3ObM6qPnrUbjM=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "intellij-idea";
 
@@ -40,12 +26,7 @@ jetbrains.mkJetBrainsProduct {
   product = "IntelliJ IDEA";
   productShort = "IDEA";
 
-  # update-script-start: version
-  version = "2026.2.3";
-  buildNumber = "262.10968.63";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/in/intellij-idea/version.json b/pkgs/by-name/in/intellij-idea/version.json
new file mode 100644
index 000000000000..69e08a78e2fb
--- /dev/null
+++ b/pkgs/by-name/in/intellij-idea/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.3",
+  "buildNumber": "262.10968.63",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.2.3.tar.gz",
+      "hash": "sha256-aHUciuTUlAclHNGX33lfvtkbb9yF0QxzxGSameSWqzc="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.2.3-aarch64.tar.gz",
+      "hash": "sha256-hzKG3WQGlxojEYJ+3WbFYGDDRVgqSmsXdOOSUYOwLsU="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.2.3-aarch64.dmg",
+      "hash": "sha256-qsPNxthEG5QFJHP+43qWeSQqNvSfYP3ObM6qPnrUbjM="
+    }
+  }
+}
diff --git a/pkgs/by-name/je/jetbrains-gateway/package.nix b/pkgs/by-name/je/jetbrains-gateway/package.nix
index 05c00274511d..291ef7b98900 100644
--- a/pkgs/by-name/je/jetbrains-gateway/package.nix
+++ b/pkgs/by-name/je/jetbrains-gateway/package.nix
@@ -10,26 +10,12 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.tar.gz";
-      hash = "sha256-FdjMPo4SyWAojyqKm+FFdt3f7NuEfSFvH8I2ctygxjE=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2-aarch64.tar.gz";
-      hash = "sha256-bYLMkv7/aNFyZOBLFp0SBFA44YCzFjqArTWEpJO+jmo=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2-aarch64.dmg";
-      hash = "sha256-FUus7mjiYWAiyIihEjhpEILYupLAFdjrA8xClovJU2o=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "gateway";
 
@@ -37,12 +23,7 @@ jetbrains.mkJetBrainsProduct {
   product = "JetBrains Gateway";
   productShort = "Gateway";
 
-  # update-script-start: version
-  version = "2026.2";
-  buildNumber = "262.8665.250";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/je/jetbrains-gateway/version.json b/pkgs/by-name/je/jetbrains-gateway/version.json
new file mode 100644
index 000000000000..415ff3428fd8
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-gateway/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2",
+  "buildNumber": "262.8665.250",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.tar.gz",
+      "hash": "sha256-FdjMPo4SyWAojyqKm+FFdt3f7NuEfSFvH8I2ctygxjE="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2-aarch64.tar.gz",
+      "hash": "sha256-bYLMkv7/aNFyZOBLFp0SBFA44YCzFjqArTWEpJO+jmo="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2-aarch64.dmg",
+      "hash": "sha256-FUus7mjiYWAiyIihEjhpEILYupLAFdjrA8xClovJU2o="
+    }
+  }
+}
diff --git a/pkgs/by-name/je/jetbrains-mps/package.nix b/pkgs/by-name/je/jetbrains-mps/package.nix
index c1227dcfcc55..0cafcdeb81fe 100644
--- a/pkgs/by-name/je/jetbrains-mps/package.nix
+++ b/pkgs/by-name/je/jetbrains-mps/package.nix
@@ -9,38 +9,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz";
-      hash = "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz";
-      hash = "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/mps/2026.1/MPS-2026.1-macos-aarch64.dmg";
-      hash = "sha256-5VtPS26/vCKa+mfDAQKgd9x5A+Cqv39Kz+2EKkgul+I=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "mps";
 
   wmClass = "jetbrains-MPS";
   product = "MPS";
 
-  # update-script-start: version
-  version = "2026.1";
-  buildNumber = "261.25134.779";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/je/jetbrains-mps/version.json b/pkgs/by-name/je/jetbrains-mps/version.json
new file mode 100644
index 000000000000..ca0912b64241
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-mps/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.1",
+  "buildNumber": "261.25134.779",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz",
+      "hash": "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/mps/2026.1/MPS-2026.1.tar.gz",
+      "hash": "sha256-NbURKu1jTPoJQvV8FpMacBa+FehF7XfF6xZmIhFlb2A="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/mps/2026.1/MPS-2026.1-macos-aarch64.dmg",
+      "hash": "sha256-5VtPS26/vCKa+mfDAQKgd9x5A+Cqv39Kz+2EKkgul+I="
+    }
+  }
+}
diff --git a/pkgs/by-name/ph/phpstorm/package.nix b/pkgs/by-name/ph/phpstorm/package.nix
index 23b0d0b4ccac..0b16a8f5bee3 100644
--- a/pkgs/by-name/ph/phpstorm/package.nix
+++ b/pkgs/by-name/ph/phpstorm/package.nix
@@ -10,38 +10,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1.tar.gz";
-      hash = "sha256-SZr1Qd3ISuTsMuuoLFc0O79kvPMrSz26PmLeKvRJLbQ=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-W+59PmLs47hhAtjbM+4ARb1WQS1MmPiL/GuIoQ887mU=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-fI60xJ94onmXAzJBy3+GUHnJH+/ukQTCuU2j3s1ZI5o=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "phpstorm";
 
   wmClass = "jetbrains-phpstorm";
   product = "PhpStorm";
 
-  # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.325";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/ph/phpstorm/version.json b/pkgs/by-name/ph/phpstorm/version.json
new file mode 100644
index 000000000000..79cab51b2497
--- /dev/null
+++ b/pkgs/by-name/ph/phpstorm/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.0.1",
+  "buildNumber": "262.8665.325",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1.tar.gz",
+      "hash": "sha256-SZr1Qd3ISuTsMuuoLFc0O79kvPMrSz26PmLeKvRJLbQ="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1-aarch64.tar.gz",
+      "hash": "sha256-W+59PmLs47hhAtjbM+4ARb1WQS1MmPiL/GuIoQ887mU="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1-aarch64.dmg",
+      "hash": "sha256-fI60xJ94onmXAzJBy3+GUHnJH+/ukQTCuU2j3s1ZI5o="
+    }
+  }
+}
diff --git a/pkgs/by-name/py/pycharm-oss/package.nix b/pkgs/by-name/py/pycharm-oss/package.nix
index 798f9a24069f..ca170f22185b 100644
--- a/pkgs/by-name/py/pycharm-oss/package.nix
+++ b/pkgs/by-name/py/pycharm-oss/package.nix
@@ -8,34 +8,12 @@
   # keep-sorted end
 }:
 let
-  src = jetbrains.mkJetBrainsSource {
-    # update-script-start: source-args
-    version = "2025.3.3";
-    buildNumber = "253.31033.139";
-    buildType = "pycharm";
-    ideaHash = "sha256-GRlWzpHvgy7P+vw+UWApyPpLLzWiHmvsC8HLPUyrshQ=";
-    androidHash = "sha256-FA/6ry1M7+RISJL+2SR9QkDvAGJAkXhFMh9YoOEU5nk=";
-    jpsHash = "sha256-iHpt926BDLNUwHRXvkqVgwlWiLo1qSZEaGeJcS0Fjmk=";
-    restarterHash = "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=";
-    mvnDeps = ./maven_artefacts.json;
-    repositories = [
-      "repo1.maven.org/maven2"
-      "packages.jetbrains.team/maven/p/ij/intellij-dependencies"
-      "dl.google.com/dl/android/maven2"
-      "download.jetbrains.com/teamcity-repository"
-      "packages.jetbrains.team/maven/p/grazi/grazie-platform-public"
-      "packages.jetbrains.team/maven/p/kpm/public"
-      "packages.jetbrains.team/maven/p/ki/maven"
-      "maven.pkg.jetbrains.space/public/p/compose/dev"
-      "packages.jetbrains.team/maven/p/amper/amper"
-      "packages.jetbrains.team/maven/p/kt/bootstrap"
-    ];
-    kotlin-jps-plugin = {
-      version = "2.2.20";
-      hash = "sha256-+jGghK2+yq+YFm5zT7ob+WTgTiJnHXAjDtlZjOzSISQ=";
-    };
-    # update-script-end: source-args
-  };
+  src = jetbrains.mkJetBrainsSource (
+    lib.importJSON ./source_args.json
+    // {
+      mvnDeps = ./maven_artefacts.json;
+    }
+  );
 in
 jetbrains.mkJetBrainsProduct {
   inherit src fsnotifier;
diff --git a/pkgs/by-name/py/pycharm-oss/source_args.json b/pkgs/by-name/py/pycharm-oss/source_args.json
new file mode 100644
index 000000000000..210349629bc8
--- /dev/null
+++ b/pkgs/by-name/py/pycharm-oss/source_args.json
@@ -0,0 +1,25 @@
+{
+  "version": "2025.3.3",
+  "buildNumber": "253.31033.139",
+  "buildType": "pycharm",
+  "ideaHash": "sha256-GRlWzpHvgy7P+vw+UWApyPpLLzWiHmvsC8HLPUyrshQ=",
+  "androidHash": "sha256-FA/6ry1M7+RISJL+2SR9QkDvAGJAkXhFMh9YoOEU5nk=",
+  "jpsHash": "sha256-iHpt926BDLNUwHRXvkqVgwlWiLo1qSZEaGeJcS0Fjmk=",
+  "restarterHash": "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=",
+  "repositories": [
+    "repo1.maven.org/maven2",
+    "packages.jetbrains.team/maven/p/ij/intellij-dependencies",
+    "dl.google.com/dl/android/maven2",
+    "download.jetbrains.com/teamcity-repository",
+    "packages.jetbrains.team/maven/p/grazi/grazie-platform-public",
+    "packages.jetbrains.team/maven/p/kpm/public",
+    "packages.jetbrains.team/maven/p/ki/maven",
+    "maven.pkg.jetbrains.space/public/p/compose/dev",
+    "packages.jetbrains.team/maven/p/amper/amper",
+    "packages.jetbrains.team/maven/p/kt/bootstrap"
+  ],
+  "kotlin-jps-plugin": {
+    "version": "2.2.20",
+    "hash": "sha256-+jGghK2+yq+YFm5zT7ob+WTgTiJnHXAjDtlZjOzSISQ="
+  }
+}
diff --git a/pkgs/by-name/py/pycharm/package.nix b/pkgs/by-name/py/pycharm/package.nix
index 1997c7b61793..d2a54e13d693 100644
--- a/pkgs/by-name/py/pycharm/package.nix
+++ b/pkgs/by-name/py/pycharm/package.nix
@@ -11,38 +11,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.3.tar.gz";
-      hash = "sha256-6OT75Nq0Q5DQn2geBZoxbmksq9JLLhHOmP92yBIPoxM=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.3-aarch64.tar.gz";
-      hash = "sha256-waxrdED02JRiQdYCIg6dua+sdfQYMcoh3FFozfNonQ4=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.3-aarch64.dmg";
-      hash = "sha256-o4hXS1XSwywItdc7oDAsZpCBBgrCCYjbt2d+hD4s77A=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "pycharm";
 
   wmClass = "jetbrains-pycharm";
   product = "PyCharm";
 
-  # update-script-start: version
-  version = "2026.2.3";
-  buildNumber = "262.10968.92";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/py/pycharm/version.json b/pkgs/by-name/py/pycharm/version.json
new file mode 100644
index 000000000000..b036d5e7a67c
--- /dev/null
+++ b/pkgs/by-name/py/pycharm/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.3",
+  "buildNumber": "262.10968.92",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/python/pycharm-2026.2.3.tar.gz",
+      "hash": "sha256-6OT75Nq0Q5DQn2geBZoxbmksq9JLLhHOmP92yBIPoxM="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/python/pycharm-2026.2.3-aarch64.tar.gz",
+      "hash": "sha256-waxrdED02JRiQdYCIg6dua+sdfQYMcoh3FFozfNonQ4="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/python/pycharm-2026.2.3-aarch64.dmg",
+      "hash": "sha256-o4hXS1XSwywItdc7oDAsZpCBBgrCCYjbt2d+hD4s77A="
+    }
+  }
+}
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index fcce88fa0ad9..84e59e5efe06 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -21,38 +21,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1.tar.gz";
-      hash = "sha256-fpc9aJufO2Qiw7dyr1uOsMHsvBruFuX4D0KY1erpmwo=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-MuK1dvi3fnPdSyETPeEkW4k7hNFPkHYtaKjp/IZzdIU=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-q0UXuh2RuH0sC1kqbjv0QcxmLtml9v3qeLRVcjCCVuw=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 (jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "rider";
 
   wmClass = "jetbrains-rider";
   product = "Rider";
 
-  # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.385";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/ri/rider/version.json b/pkgs/by-name/ri/rider/version.json
new file mode 100644
index 000000000000..7af44aadffe1
--- /dev/null
+++ b/pkgs/by-name/ri/rider/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.0.1",
+  "buildNumber": "262.8665.385",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1.tar.gz",
+      "hash": "sha256-fpc9aJufO2Qiw7dyr1uOsMHsvBruFuX4D0KY1erpmwo="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.tar.gz",
+      "hash": "sha256-MuK1dvi3fnPdSyETPeEkW4k7hNFPkHYtaKjp/IZzdIU="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.dmg",
+      "hash": "sha256-q0UXuh2RuH0sC1kqbjv0QcxmLtml9v3qeLRVcjCCVuw="
+    }
+  }
+}
diff --git a/pkgs/by-name/ru/ruby-mine/package.nix b/pkgs/by-name/ru/ruby-mine/package.nix
index 5bec5678faea..1575b562394a 100644
--- a/pkgs/by-name/ru/ruby-mine/package.nix
+++ b/pkgs/by-name/ru/ruby-mine/package.nix
@@ -10,38 +10,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.tar.gz";
-      hash = "sha256-k+T5QDCIcuqHWrjhoCGcym/Q9v4YBviacg9rnNFBIRM=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.tar.gz";
-      hash = "sha256-2T6thTMYAlfb6yJKbpuIyVtj7Af/P3AjQAVl16H35nM=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.dmg";
-      hash = "sha256-rgskPMKLtgPpdSbbENJcE4g75VzqeWPLzxoXqzln67k=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "ruby-mine";
 
   wmClass = "jetbrains-rubymine";
   product = "RubyMine";
 
-  # update-script-start: version
-  version = "2026.2";
-  buildNumber = "262.8665.308";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/ru/ruby-mine/version.json b/pkgs/by-name/ru/ruby-mine/version.json
new file mode 100644
index 000000000000..2e9bf06a2751
--- /dev/null
+++ b/pkgs/by-name/ru/ruby-mine/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2",
+  "buildNumber": "262.8665.308",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.2.tar.gz",
+      "hash": "sha256-k+T5QDCIcuqHWrjhoCGcym/Q9v4YBviacg9rnNFBIRM="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.tar.gz",
+      "hash": "sha256-2T6thTMYAlfb6yJKbpuIyVtj7Af/P3AjQAVl16H35nM="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.dmg",
+      "hash": "sha256-rgskPMKLtgPpdSbbENJcE4g75VzqeWPLzxoXqzln67k="
+    }
+  }
+}
diff --git a/pkgs/by-name/ru/rust-rover/package.nix b/pkgs/by-name/ru/rust-rover/package.nix
index 3c3821251b4e..00bb252628ee 100644
--- a/pkgs/by-name/ru/rust-rover/package.nix
+++ b/pkgs/by-name/ru/rust-rover/package.nix
@@ -15,38 +15,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.3.tar.gz";
-      hash = "sha256-+sDVAwcwHs22mZj+6zOPEoepbpwC0gUWXsTh2MDtQKY=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.3-aarch64.tar.gz";
-      hash = "sha256-ki+LKA8VBo6rvNcx5/IFmYDYJ1MPfvC0TvwKWRG/Yjg=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/rustrover/RustRover-2026.2.3-aarch64.dmg";
-      hash = "sha256-f1yhrXV4YGwYJnG5hxYO/YCITDvptV6f63axFQ2AKd0=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "rust-rover";
 
   wmClass = "jetbrains-rustrover";
   product = "RustRover";
 
-  # update-script-start: version
-  version = "2026.2.3";
-  buildNumber = "262.10968.75";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/ru/rust-rover/version.json b/pkgs/by-name/ru/rust-rover/version.json
new file mode 100644
index 000000000000..acf90afd40d0
--- /dev/null
+++ b/pkgs/by-name/ru/rust-rover/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.3",
+  "buildNumber": "262.10968.75",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.2.3.tar.gz",
+      "hash": "sha256-+sDVAwcwHs22mZj+6zOPEoepbpwC0gUWXsTh2MDtQKY="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.2.3-aarch64.tar.gz",
+      "hash": "sha256-ki+LKA8VBo6rvNcx5/IFmYDYJ1MPfvC0TvwKWRG/Yjg="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.2.3-aarch64.dmg",
+      "hash": "sha256-f1yhrXV4YGwYJnG5hxYO/YCITDvptV6f63axFQ2AKd0="
+    }
+  }
+}
diff --git a/pkgs/by-name/we/webstorm/package.nix b/pkgs/by-name/we/webstorm/package.nix
index 4129e38dfd24..9a19bb0fc69c 100644
--- a/pkgs/by-name/we/webstorm/package.nix
+++ b/pkgs/by-name/we/webstorm/package.nix
@@ -10,38 +10,19 @@
   # keep-sorted end
 }:
 let
-  system = stdenv.hostPlatform.system;
-  # update-script-start: urls
-  urls = {
-    x86_64-linux = {
-      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1.tar.gz";
-      hash = "sha256-FEe4EDYWJwGt5hEdbf0A6g2+ZyIrX4ztzQYmZe5GZPg=";
-    };
-    aarch64-linux = {
-      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-pt1MwGNXHT1QlePbVdtkwtYpenKlf53DGDG24+PM9tc=";
-    };
-    aarch64-darwin = {
-      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-WtvL7DLrchsKlMPrsYeluxoPo/sXBaUw0WO1mlxtHkc=";
-    };
-  };
-  # update-script-end: urls
+  inherit (stdenv.hostPlatform) system;
+  versionInfo = lib.importJSON ./version.json;
 in
 jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
+  inherit (versionInfo) version buildNumber;
 
   pname = "webstorm";
 
   wmClass = "jetbrains-webstorm";
   product = "WebStorm";
 
-  # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.341";
-  # update-script-end: version
-
-  src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
+  src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
   jdk =
diff --git a/pkgs/by-name/we/webstorm/version.json b/pkgs/by-name/we/webstorm/version.json
new file mode 100644
index 000000000000..f7f801469f1b
--- /dev/null
+++ b/pkgs/by-name/we/webstorm/version.json
@@ -0,0 +1,18 @@
+{
+  "version": "2026.2.0.1",
+  "buildNumber": "262.8665.341",
+  "urls": {
+    "x86_64-linux": {
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1.tar.gz",
+      "hash": "sha256-FEe4EDYWJwGt5hEdbf0A6g2+ZyIrX4ztzQYmZe5GZPg="
+    },
+    "aarch64-linux": {
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1-aarch64.tar.gz",
+      "hash": "sha256-pt1MwGNXHT1QlePbVdtkwtYpenKlf53DGDG24+PM9tc="
+    },
+    "aarch64-darwin": {
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1-aarch64.dmg",
+      "hash": "sha256-WtvL7DLrchsKlMPrsYeluxoPo/sXBaUw0WO1mlxtHkc="
+    }
+  }
+}
