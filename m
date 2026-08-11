From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustPlatform.fetchCargoVendor: make crates URL configurable
Date: Tue, 11 Aug 2026 19:49:17 +0000
Message-ID: <551591.patch.1fe405a9b49c@nixpkgs.nixlore.dev>
In-Reply-To: <551591@nixpkgs.nixlore.dev>
References: <551591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551591/commits/1fe405a9b49c256fb7bc49e0acc5482fdd7f27fa
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md      | 21 ++++++++++++++
 .../rust/fetch-cargo-vendor-util.py           | 23 +++++++++------
 .../build-support/rust/fetch-cargo-vendor.nix | 29 ++++++++++++++++++-
 3 files changed, 63 insertions(+), 10 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 48c395f482d0..d2efc5fe0aee 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -465,6 +465,27 @@ also be used:
 * `patches`: patches to apply before vendoring. This is useful when
   the `Cargo.lock`/`Cargo.toml` files need to be patched before
   vendoring.
+* `registryDlOverrides`: attribute set mapping a `Cargo.lock` source
+  string to a download URL that overrides the `dl` value advertised
+  by the registry's `config.json`. This is useful for routing crate
+  downloads through an internal mirror (e.g. an Artifactory or Nexus
+  proxy) in corporate or air-gapped environments where builds cannot
+  reach `crates.io` directly, and for pinning downloads to a mirror
+  you control so that upstream outages or changes do not break
+  builds. The URL follows the same substitution rules as the registry
+  `dl` field (see the [Cargo registry index configuration reference](https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration)).
+  A bare URL with no `{...}` placeholders is treated as
+  `<url>/{crate}/{version}/download`. Example:
+  ```nix
+  {
+    registryDlOverrides = {
+      "registry+https://github.com/rust-lang/crates.io-index" =
+        "https://artifacts.example.com/artifactory/api/cargo/crates";
+      "registry+https://github.com/rust-lang/staging.crates.io-index.git" =
+        "https://artifacts.example.com/artifactory/api/cargo/staging-crates";
+    };
+  }
+  ```
 
 If a `Cargo.lock` file is available, you can alternatively use the
 `importCargoLock` function. In contrast to `fetchCargoVendor`, this
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index b3d7d6169e27..406445f255a5 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -231,11 +231,6 @@ def download_file_with_checksum(url: str, destination_path: Path) -> str:
 # Fetch the config.json file and get the .dl key from it
 # See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
 def fetch_dl_for_registry_source(source: RegistrySource) -> str:
-    # We hardcode the .dl value for crates-io registries to avoid having to clone the git repo, saving a few seconds
-    if source.ind == 0:
-        return "https://static.crates.io/crates"
-
-    eprint(f'Fetching .dl value for registry "{source.url}"')
     if source.is_sparse:
         url = source.url + "/config.json"
 
@@ -333,7 +328,7 @@ def make_tarball_relpath(pkg: RegistryPackage) -> Path:
     return reldir / filename
 
 
-def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
+def create_vendor_staging(lockfile_path: Path, out_dir: Path, registry_dl_overrides_path: Path) -> None:
     lockfile = load_lockfile(lockfile_path)
 
     out_dir.mkdir(exist_ok=True)
@@ -347,10 +342,19 @@ def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
     for source in git_sources:
         download_git_tree(source.url, source.git_sha_rev, out_dir)
 
+    with registry_dl_overrides_path.open("rb") as f:
+        registry_dl_overrides: dict[str, str] = json.load(f)
+
     raw_registry_source_to_dl: dict[str, str] = {}
     for source in registry_sources:
-        dl = fetch_dl_for_registry_source(source)
-        eprint(f'Using .dl value of "{dl}" for registry "{source.raw}"')
+        if source.raw in registry_dl_overrides:
+            dl = registry_dl_overrides[source.raw]
+            eprint(f'Using explicitly specified .dl value of "{dl}" for registry "{source.raw}"')
+        else:
+            eprint(f'Fetching .dl value for registry "{source.raw}"')
+            dl = fetch_dl_for_registry_source(source)
+            eprint(f'Using .dl value of "{dl}" for registry "{source.raw}"')
+
         raw_registry_source_to_dl[source.raw] = dl
 
     eprint(f"Downloading crate tarballs with {MAX_WORKERS} workers...")
@@ -592,7 +596,8 @@ def main() -> None:
     subcommand_func_dict = {
         "create-vendor-staging": lambda: create_vendor_staging(
             lockfile_path=Path(sys.argv[2]),
-            out_dir=Path(sys.argv[3])
+            out_dir=Path(sys.argv[3]),
+            registry_dl_overrides_path=Path(sys.argv[4])
         ),
         "create-vendor": lambda: create_vendor(
             vendor_staging_dir=Path(sys.argv[2]),
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index b37199c022f6..e0b41ccda58c 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   runCommand,
   writers,
+  writeText,
   python3,
   cargo,
   gitMinimal,
@@ -42,6 +43,7 @@ let
     "pname"
     "version"
     "nativeBuildInputs"
+    "registryDlOverrides"
     "hash"
   ];
 
@@ -63,12 +65,33 @@ in
   name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
   nativeBuildInputs ? [ ],
+  # An attrset mapping a Cargo.lock registry source string to a `dl` value.
+  # `dl` is used as a template for constructing crate download URLs.
+  # The provided value overrides the `dl` value advertised by the registry's config.json
+  # See the Cargo registry index configuration reference for the schema of `dl`:
+  # https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
+  #
+  # Example:
+  #   registryDlOverrides = {
+  #     "registry+https://github.com/rust-lang/crates.io-index" = "https://artifacts.example.com/artifactory/api/cargo/crates";
+  #     "registry+https://github.com/rust-lang/staging.crates.io-index.git" = "https://artifacts.example.com/artifactory/api/cargo/staging-crates";
+  #   };
+  registryDlOverrides ? { },
   ...
 }@args:
 
+assert (lib.all lib.isString (lib.attrValues registryDlOverrides));
+
 # TODO: add asserts about pname version and name
 
 let
+  # Hardcoding the .dl values for crates.io speeds up the
+  # non-sparse logic by avoiding having to clone the repo
+  defaultRegistryDlOverrides = {
+    "registry+https://github.com/rust-lang/crates.io-index" = "https://static.crates.io/crates";
+    "sparse+https://index.crates.io/" = "https://static.crates.io/crates";
+  };
+
   vendorStaging = stdenvNoCC.mkDerivation (
     {
       name = "${name}-vendor-staging";
@@ -82,6 +105,10 @@ let
       ]
       ++ nativeBuildInputs;
 
+      registryDlOverridesFile = writeText "registry-dl-overrides.json" (
+        builtins.toJSON (defaultRegistryDlOverrides // registryDlOverrides)
+      );
+
       buildPhase = ''
         runHook preBuild
 
@@ -89,7 +116,7 @@ let
           cd "$cargoRoot"
         fi
 
-        fetch-cargo-vendor-util create-vendor-staging ./Cargo.lock "$out"
+        fetch-cargo-vendor-util create-vendor-staging ./Cargo.lock "$out" "$registryDlOverridesFile"
 
         runHook postBuild
       '';
