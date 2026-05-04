From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtensor: init at 438
Date: Mon, 04 May 2026 02:09:33 +0000
Message-ID: <516308.patch.7e750523cb14@nixpkgs.nixlore.dev>
In-Reply-To: <516308@nixpkgs.nixlore.dev>
References: <516308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516308/commits/7e750523cb142fc26c3f80fa14728c07a78bcd1b
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../su/subtensor/fix-vendor-path-deps.py      | 96 ++++++++++++++++++
 pkgs/by-name/su/subtensor/package.nix         | 99 +++++++++++++++++++
 2 files changed, 195 insertions(+)
 create mode 100644 pkgs/by-name/su/subtensor/fix-vendor-path-deps.py
 create mode 100644 pkgs/by-name/su/subtensor/package.nix

diff --git a/pkgs/by-name/su/subtensor/fix-vendor-path-deps.py b/pkgs/by-name/su/subtensor/fix-vendor-path-deps.py
new file mode 100644
index 000000000000..925b7bb8f34f
--- /dev/null
+++ b/pkgs/by-name/su/subtensor/fix-vendor-path-deps.py
@@ -0,0 +1,96 @@
+"""Fix intra-workspace path deps in vendored git-source crates.
+
+fetchCargoVendor copies crate dirs from git sources verbatim, without
+rewriting intra-workspace path deps the way `cargo vendor` would. Build
+tools such as substrate-wasm-builder spawn a fresh cargo with no lock file;
+that fresh resolution follows path deps literally and chokes on
+monorepo-relative paths that no longer exist in the flattened vendor layout.
+"""
+
+import os
+import sys
+import tomllib
+from pathlib import Path
+
+import tomli_w
+
+DEP_TABLES = ("dependencies", "dev-dependencies", "build-dependencies")
+
+
+def normalize(name):
+    return name.replace("_", "-")
+
+
+def iter_dep_tables(manifest):
+    roots = [
+        manifest,
+        *((manifest.get("target") or {}).values()),
+        manifest.get("workspace") or {},
+    ]
+    for root in roots:
+        if not isinstance(root, dict):
+            continue
+        for tbl in DEP_TABLES:
+            t = root.get(tbl)
+            if isinstance(t, dict):
+                yield t
+
+
+def build_crate_map(src_dir):
+    crate_map = {}
+    for d in src_dir.iterdir():
+        manifest_path = d / "Cargo.toml"
+        if not manifest_path.is_file():
+            continue
+        with manifest_path.open("rb") as fh:
+            manifest = tomllib.load(fh)
+        name = manifest.get("package", {}).get("name")
+        if name:
+            crate_map[normalize(name)] = d
+    return crate_map
+
+
+def fix_manifest(toml_path, crate_map):
+    with toml_path.open("rb") as fh:
+        manifest = tomllib.load(fh)
+
+    crate_dir = toml_path.parent
+    changed = False
+    for table in iter_dep_tables(manifest):
+        for alias, spec in table.items():
+            if not isinstance(spec, dict):
+                continue
+            path = spec.get("path")
+            if not path or (crate_dir / path).is_dir():
+                continue
+            package = spec.get("package", alias)
+            target = crate_map.get(normalize(package))
+            if target is None:
+                # cargo lazily resolves; deps that aren't pulled into the active
+                # build (dev-deps of transitive crates, optional/feature-gated,
+                # target-conditional, etc.) never get their Cargo.toml loaded,
+                # so a dangling path is harmless. Warn so it's visible.
+                print(f"{toml_path}: skipping unresolved {package!r} -> {path!r}", file=sys.stderr)
+                continue
+            new_path = os.path.relpath(target, crate_dir)
+            print(f"{toml_path}: {package} {path!r} -> {new_path!r}", file=sys.stderr)
+            spec["path"] = new_path
+            changed = True
+
+    if changed:
+        with toml_path.open("wb") as fh:
+            tomli_w.dump(manifest, fh)
+
+
+def main():
+    vendor_dir = Path(sys.argv[1])
+    for src_dir in sorted(vendor_dir.glob("source-git-*")):
+        if not src_dir.is_dir():
+            continue
+        crate_map = build_crate_map(src_dir)
+        for toml_path in sorted(src_dir.glob("*/Cargo.toml")):
+            fix_manifest(toml_path, crate_map)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/su/subtensor/package.nix b/pkgs/by-name/su/subtensor/package.nix
new file mode 100644
index 000000000000..572d7535f05d
--- /dev/null
+++ b/pkgs/by-name/su/subtensor/package.nix
@@ -0,0 +1,99 @@
+{
+  clang,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  protobuf,
+  python3,
+  rocksdb,
+  rustPlatform,
+  rustc,
+}:
+
+let
+  python = python3.withPackages (ps: [ ps.tomli-w ]);
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "subtensor";
+  version = "438";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "RaoFoundation";
+    repo = "subtensor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZQxI3aBK1oHO6DAf0SePfLYy6AM+ADNC7wWXBMPFTSg=";
+  };
+
+  cargoHash = "sha256-qpheM5oLcLOexjnlZCpgJKbpb3OjUvu4Z/QHq27CkFU=";
+
+  postPatch = ''
+    # cargoSetupHook substitutes @vendor@ into a temp copy appended to the
+    # source .cargo/config.toml, but leaves the vendor dir's own config.toml
+    # unsubstituted. wasm-builder's child cargo reads that file directly,
+    # so we need to manually do the substitution there
+    substituteInPlace "$cargoDepsCopy/.cargo/config.toml" \
+      --subst-var-by vendor "$cargoDepsCopy"
+
+    # fetchCargoVendor does not rewrite intra-workspace path deps in vendored
+    # git-source crates (unlike `cargo vendor`). Fix them so that
+    # substrate-wasm-builder's fresh cargo invocation can resolve its deps
+    ${python.interpreter} ${./fix-vendor-path-deps.py} "$cargoDepsCopy"
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "node-subtensor"
+  ];
+
+  nativeBuildInputs = [
+    clang
+    pkg-config
+    protobuf
+    rustPlatform.bindgenHook
+    rustc.llvmPackages.lld
+  ];
+
+  buildInputs = [
+    openssl
+    rocksdb
+  ];
+
+  env =
+    let
+      inherit (rustc.llvmPackages) clang-unwrapped libclang;
+      majorVersion = lib.versions.major clang-unwrapped.version;
+      resourceDir = "${lib.getLib clang-unwrapped}/lib/clang/${majorVersion}";
+      includeDir = "${lib.getLib libclang}/lib/clang/${majorVersion}/include";
+    in
+    {
+      OPENSSL_NO_VENDOR = "1";
+      PROTOC = "${protobuf}/bin/protoc";
+      ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+
+      # wasm-builder compiles the runtime blob for wasm32v1-none, but cc-rs
+      # inherits the nix-wrapped host gcc from $CC, which rejects wasm-only
+      # flags such as -mmutable-globals. Point that target at an unwrapped
+      # clang, which can target wasm
+      CC_wasm32v1_none = lib.getExe clang-unwrapped;
+      CFLAGS_wasm32v1_none = "-isystem ${includeDir} -resource-dir ${resourceDir}";
+      WASM_BUILD_RUSTFLAGS = "-C link-arg=--allow-undefined";
+    };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(\\d+)" ];
+  };
+
+  meta = {
+    description = "Bittensor blockchain layer (Subtensor node)";
+    homepage = "https://github.com/RaoFoundation/subtensor";
+    changelog = "https://github.com/RaoFoundation/subtensor/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kilyanni ];
+    mainProgram = "node-subtensor";
+    platforms = lib.platforms.linux;
+  };
+})
