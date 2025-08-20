From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Wed, 20 Aug 2025 16:58:09 +0000
Message-ID: <435324.patch.55c848b1ec76@nixpkgs.nixlore.dev>
In-Reply-To: <435324@nixpkgs.nixlore.dev>
References: <435324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435324/commits/55c848b1ec7616bf4fd6e70a624c260b31e997e5
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is achieved by having subdirs in the vendor dir
---
 .../rust/fetch-cargo-vendor-util.py           | 102 ++++++++++++------
 .../build-support/rust/fetch-cargo-vendor.nix |   1 +
 2 files changed, 73 insertions(+), 30 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c4217..64b2c89b18f3 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -6,6 +6,7 @@ import re
 import shutil
 import subprocess
 import sys
+import tomli_w
 import tomllib
 from os.path import islink, realpath
 from pathlib import Path
@@ -264,14 +265,67 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
     cargo_lock_toml = load_toml(lockfile_path)
     lockfile_version = get_lockfile_version(cargo_lock_toml)
 
-    config_lines = [
-        '[source.vendored-sources]',
-        'directory = "@vendor@"',
-        '[source.crates-io]',
-        'replace-with = "vendored-sources"',
-    ]
+    # we reserve registry index 0 for crates-io
+    source_to_ind: dict[str, str] = {
+        "registry+https://github.com/rust-lang/crates.io-index": "registry-0",
+        "sparse+https://index.crates.io/": "registry-0"
+    }
+
+    next_registry_ind = 1
+    next_git_ind = 0
+
+    source_config = {}
+
+    source_config["_vendored-source-registry-0"] = {}
+    source_config["_vendored-source-registry-0"]["directory"] = "@vendor@/source-registry-0"
+    source_config["crates-io"] = {}
+    source_config["crates-io"]["replace-with"] = "_vendored-source-registry-0"
+
+    for pkg in cargo_lock_toml["package"]:
+        # ignore local dependenices
+        if "source" not in pkg.keys():
+            continue
+        source: str = pkg["source"]
+        if source in source_to_ind:
+            continue
+
+        if source.startswith("git+"):
+            ind = f"git-{next_git_ind}"
+            next_git_ind += 1
+
+            source_info = parse_git_source(pkg["source"], lockfile_version)
+
+            selector = {}
+            selector["git"] = source_info["url"]
+            if source_info["type"] is not None:
+                selector[source_info["type"]] = source_info["value"]
+        elif source.startswith("registry+") or source.startswith("sparse+"):
+            ind = f"registry-{next_registry_ind}"
+            next_registry_ind += 1
+
+            registry = source[9:] if source.startswith("registry+") else source
+
+            selector = {}
+            selector["registry"] = registry
+        else:
+            raise Exception(f"Can't process source: {source}.")
+
+        vendored_source_key = f'_vendored-source-{ind}'
+        source_config[vendored_source_key] = {}
+        source_config[vendored_source_key]["directory"] = f"@vendor@/source-{ind}"
+
+        original_source_key = f'_original-source-{ind}'
+        source_config[original_source_key] = selector
+        source_config[original_source_key]["replace-with"] = vendored_source_key
+
+        source_to_ind[source] = ind
+
+    config_path = out_dir / ".cargo" / "config.toml"
+    config_path.parent.mkdir()
+
+    with open(config_path, "wb") as config_file:
+        tomli_w.dump({"source": source_config}, config_file)
 
-    seen_source_keys = set()
     for pkg in cargo_lock_toml["package"]:
 
         # ignore local dependenices
@@ -279,13 +333,15 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
             continue
 
         source: str = pkg["source"]
-
-        dir_name = f"{pkg["name"]}-{pkg["version"]}"
-        crate_out_dir = out_dir / dir_name
+        source_ind = source_to_ind[source]
+        crate_dir_name = f"{pkg["name"]}-{pkg["version"]}"
+        source_dir_name = f"source-{source_ind}"
+        crate_out_dir = out_dir / source_dir_name / crate_dir_name
+        crate_out_dir.parent.mkdir(exist_ok=True)
 
         if source.startswith("git+"):
 
-            source_info = parse_git_source(pkg["source"], lockfile_version)
+            source_info = parse_git_source(source, lockfile_version)
 
             git_sha_rev = source_info["git_sha_rev"]
             git_tree = vendor_staging_dir / "git" / git_sha_rev
@@ -296,23 +352,13 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
             with open(crate_out_dir / ".cargo-checksum.json", "w") as f:
                 json.dump({"files": {}}, f)
 
-            source_key = source[0:source.find("#")]
-
-            if source_key in seen_source_keys:
-                continue
-
-            seen_source_keys.add(source_key)
-
-            config_lines.append(f'[source."{source_key}"]')
-            config_lines.append(f'git = "{source_info["url"]}"')
-            if source_info["type"] is not None:
-                config_lines.append(f'{source_info["type"]} = "{source_info["value"]}"')
-            config_lines.append('replace-with = "vendored-sources"')
+        elif source.startswith("registry+") or source.startswith("sparse+"):
+            filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
 
-        elif source.startswith("registry+"):
+            # TODO: change this, when non-crates-io registries are supported
+            dir_name = "tarballs"
 
-            filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
-            tarball_path = vendor_staging_dir / "tarballs" / filename
+            tarball_path = vendor_staging_dir / dir_name / filename
 
             extract_crate_tarball_contents(tarball_path, crate_out_dir)
 
@@ -323,10 +369,6 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
         else:
             raise Exception(f"Can't process source: {source}.")
 
-    (out_dir / ".cargo").mkdir()
-    with open(out_dir / ".cargo" / "config.toml", "w") as config_file:
-        config_file.writelines(line + "\n" for line in config_lines)
-
 
 def main() -> None:
     subcommand = sys.argv[1]
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index ff9b8a87ebbf..1a463d4689a0 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -24,6 +24,7 @@ let
   fetchCargoVendorUtil = writers.writePython3Bin "fetch-cargo-vendor-util" {
     libraries = with python3Packages; [
       requests
+      tomli-w
     ];
     flakeIgnore = [
       "E501"
