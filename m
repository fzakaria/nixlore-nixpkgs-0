From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: nixos/lib/systemd: Add rust systemd unit generator
Date: Mon, 12 Jan 2026 18:29:47 +0000
Message-ID: <479442.patch.188b1d3b67b9@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442/commits/188b1d3b67b92785a86c169f244242d56c6e0341
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A direct transliteration of the go implementation.
---
 nixos/lib/systemd-lib.nix                     | 173 +++++-
 .../systemd-unit-generator-rust/Cargo.lock    | 151 +++++
 .../systemd-unit-generator-rust/Cargo.toml    |   9 +
 .../systemd-unit-generator-rust/default.nix   |  19 +
 .../systemd-unit-generator-rust/src/main.rs   | 551 ++++++++++++++++++
 nixos/modules/system/boot/systemd.nix         |  26 +-
 6 files changed, 926 insertions(+), 3 deletions(-)
 create mode 100644 nixos/lib/systemd-unit-generator-rust/Cargo.lock
 create mode 100644 nixos/lib/systemd-unit-generator-rust/Cargo.toml
 create mode 100644 nixos/lib/systemd-unit-generator-rust/default.nix
 create mode 100644 nixos/lib/systemd-unit-generator-rust/src/main.rs

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 71361b775539..82ba3f2806d5 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -556,6 +556,12 @@ rec {
       generateUnitsGoOnly {
         inherit allowCollisions type units upstreamUnits upstreamWants packages package;
       }
+    else if cfg.unitGenerator.useRustImpl or false
+    then
+      # Fast path: only build Rust version (no comparison)
+      generateUnitsRustOnly {
+        inherit allowCollisions type units upstreamUnits upstreamWants packages package;
+      }
     else
       # Default: build bash (output) + Go (testing & comparison)
       generateUnitsBashWithGoComparison {
@@ -670,7 +676,114 @@ rec {
         ''}
       '');
 
-  # Build bash version (output) and Go version (comparison) - default behavior
+  # Build only the Rust version (when unitGenerator.useRustImpl = true)
+  # Set optional = true to make failures graceful (for comparison mode)
+  generateUnitsRustOnly =
+    {
+      allowCollisions ? true,
+      type,
+      units,
+      upstreamUnits,
+      upstreamWants,
+      packages ? cfg.packages,
+      package ? cfg.package,
+      optional ? false,
+    }:
+    let
+      typeDir =
+        {
+          system = "system";
+          initrd = "system";
+          user = "user";
+          nspawn = "nspawn";
+        }
+        .${type};
+      
+      # Compile the Rust unit generator
+      unitGenerator = pkgs.callPackage ./systemd-unit-generator-rust { };
+      
+      # Extract units by override strategy
+      unitsAutodetect = mapAttrsToList (n: v: v.unit) (
+        filterAttrs (
+          n: v: (attrByPath [ "overrideStrategy" ] "asDropinIfExists" v) == "asDropinIfExists"
+        ) units
+      );
+      
+      # Systemd.units which shall be treated as drop-in file
+      unitsDropin = mapAttrsToList (n: v: v.unit) (
+        filterAttrs (n: v: v ? overrideStrategy && v.overrideStrategy == "asDropin") units
+      );
+      
+      # Extract aliases, wantedBy, upheldBy, requiredBy
+      aliases = mapAttrs (n: v: v.aliases or []) units;
+      wantedBy = mapAttrs (n: v: v.wantedBy or []) units;
+      upheldBy = mapAttrs (n: v: v.upheldBy or []) units;
+      requiredBy = mapAttrs (n: v: v.requiredBy or []) units;
+      
+      # Create JSON config (outDir passed via command line)
+      config = pkgs.writeText "${type}-unit-gen-config.json" (builtins.toJSON {
+        inherit typeDir allowCollisions;
+        packageSource = toString package;
+        # we flatten these, because sometimes they are generated as nested list (bug?)
+        upstreamUnits = flatten upstreamUnits;
+        upstreamWants = flatten upstreamWants;
+        packages = flatten packages;
+        unitsAutodetect = map toString unitsAutodetect;
+        unitsDropin = map toString unitsDropin;
+        inherit aliases wantedBy upheldBy requiredBy;
+        isSystemType = type == "system";
+        defaultUnit = if type == "system" then cfg.defaultUnit else "";
+        ctrlAltDelUnit = if type == "system" then cfg.ctrlAltDelUnit else "";
+        lndirPath = lndir;
+        debug = cfg.unitGenerator.debug or false;
+      });
+    in
+    pkgs.runCommandLocal "${type}-units-rust-ng" { }
+      (if optional then ''
+        # Optional mode: catch failures and write marker
+        set +e
+        START_TIME=$(date +%s%3N)
+        ${optionalString (cfg.unitGenerator.debug or false) ''
+          echo "=== Building systemd units with Rust implementation ===" >&2
+        ''}
+        
+        ${if cfg.unitGenerator.debug or false then ''
+          # Debug mode: show output
+          if ${unitGenerator}/bin/systemd-unit-generator -config ${config} -out $out 2>&1 | tee $TMPDIR/rust-error.log >&2; then
+        '' else ''
+          # Non-debug mode: capture output
+          if ${unitGenerator}/bin/systemd-unit-generator -config ${config} -out $out 2>$TMPDIR/rust-error.log; then
+        ''}
+          END_TIME=$(date +%s%3N)
+          ELAPSED=$((END_TIME - START_TIME))
+          echo "Built ${type}-units with Rust in ''${ELAPSED}ms (consider enabling systemd.unitGenerator.useRustImpl)" >&2
+          exit 0
+          
+        else
+          # Rust build failed - create marker
+          rm -rf $out
+          mkdir -p $out
+          echo "Rust unit generator failed" > $out/.build-failed
+          if [ -f $TMPDIR/rust-error.log ]; then
+            cp $TMPDIR/rust-error.log $out/.error.log
+          fi
+          exit 0  # Don't fail the derivation
+        fi
+        
+      '' else ''
+        START_TIME=$(date +%s%3N)
+        ${optionalString (cfg.unitGenerator.debug or false) ''
+          echo "=== Building systemd units with Rust implementation ===" >&2
+        ''}
+        ${unitGenerator}/bin/systemd-unit-generator -config ${config} -out $out
+        END_TIME=$(date +%s%3N)
+        ELAPSED=$((END_TIME - START_TIME))
+        ${optionalString (cfg.unitGenerator.debug or false) ''
+          echo "Built ${type}-units with Rust in ''${ELAPSED}ms" >&2
+        ''}
+      '');
+
+  # Build bash version (output) and Go/Rust versions (comparison) - default behavior
   generateUnitsBashWithGoComparison =
     {
       allowCollisions ? true,
@@ -692,8 +805,14 @@ rec {
         inherit allowCollisions type units upstreamUnits upstreamWants packages package;
         optional = true;
       };
+      
+      # Build Rust version for comparison (with optional = true to allow graceful failure)
+      rustVersion = generateUnitsRustOnly {
+        inherit allowCollisions type units upstreamUnits upstreamWants packages package;
+        optional = true;
+      };
     in
-    # Return bash version as output, but compare with Go
+    # Return bash version as output, but compare with Go and Rust
     pkgs.runCommandLocal "${type}-units" { }
       ''
         # Use bash output as the actual result (just symlink the directory)
@@ -748,6 +867,56 @@ rec {
           true
         ''}
         fi
+        
+        # Compare with Rust version and warn if different
+        ${optionalString (cfg.unitGenerator.debug or false) ''
+        echo "=== Comparing bash (stable) with Rust implementation ===" >&2
+        ''}
+        
+        # Check if Rust build failed
+        if [ -f ${rustVersion}/.build-failed ]; then
+          cat >&2 <<'EOF'
+        
+        WARNING: Rust systemd unit generator failed to build!
+        
+        The Rust implementation failed to build for: ${type}-units
+        Using stable bash output.
+        EOF
+        ${optionalString (cfg.unitGenerator.debug or false) ''
+          echo "" >&2
+          echo "Build error:" >&2
+          cat ${rustVersion}/.error.log >&2 2>/dev/null || echo "(error log not available)" >&2
+        ''}
+        ${optionalString (!(cfg.unitGenerator.debug or false)) ''
+          echo "Enable systemd.unitGenerator.debug = true; to see the full error." >&2
+        ''}
+          echo "" >&2
+        elif ! diff -r ${bashVersion} ${rustVersion} > $TMPDIR/unit-diff-rust.log 2>&1; then
+          cat >&2 <<'EOF'
+        
+        WARNING: Rust systemd unit generator produced different output!
+        
+        The Rust implementation differs from bash for: ${type}-units
+        
+        Using stable bash output, but please help us by reporting this:
+          https://github.com/NixOS/nixpkgs/issues/new?template=03_bug_report_nixos.yml&title=systemd%20unit%20generator:%20Rust%20implementation%20differs%20from%20bash
+
+        To help diagnose, enable debug output and post it to the issue:
+          systemd.unitGenerator.debug = true;
+        
+        To use the Rust version only, set:
+          systemd.unitGenerator.useRustImpl = true;
+        
+        EOF
+          echo "Diff:" >&2
+          cat $TMPDIR/unit-diff-rust.log >&2 || true
+        else
+        ${if cfg.unitGenerator.debug or false then ''
+          echo "✓ Rust and bash implementations match!" >&2
+        '' else ''
+          true
+        ''}
+        fi
       '';
 
   makeJobScript =
diff --git a/nixos/lib/systemd-unit-generator-rust/Cargo.lock b/nixos/lib/systemd-unit-generator-rust/Cargo.lock
new file mode 100644
index 000000000000..8d1812776220
--- /dev/null
+++ b/nixos/lib/systemd-unit-generator-rust/Cargo.lock
@@ -0,0 +1,151 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 4
+
+[[package]]
+name = "itoa"
+version = "1.0.17"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "92ecc6618181def0457392ccd0ee51198e065e016d1d527a7ac1b6dc7c1f09d2"
+
+[[package]]
+name = "memchr"
+version = "2.7.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f52b00d39961fc5b2736ea853c9cc86238e165017a493d1d5c8eac6bdc4cc273"
+
+[[package]]
+name = "proc-macro2"
+version = "1.0.105"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "535d180e0ecab6268a3e718bb9fd44db66bbbc256257165fc699dadf70d16fe7"
+dependencies = [
+ "unicode-ident",
+]
+
+[[package]]
+name = "quote"
+version = "1.0.43"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "dc74d9a594b72ae6656596548f56f667211f8a97b3d4c3d467150794690dc40a"
+dependencies = [
+ "proc-macro2",
+]
+
+[[package]]
+name = "same-file"
+version = "1.0.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "93fc1dc3aaa9bfed95e02e6eadabb4baf7e3078b0bd1b4d7b6b0b68378900502"
+dependencies = [
+ "winapi-util",
+]
+
+[[package]]
+name = "serde"
+version = "1.0.228"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
+dependencies = [
+ "serde_core",
+ "serde_derive",
+]
+
+[[package]]
+name = "serde_core"
+version = "1.0.228"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
+dependencies = [
+ "serde_derive",
+]
+
+[[package]]
+name = "serde_derive"
+version = "1.0.228"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn",
+]
+
+[[package]]
+name = "serde_json"
+version = "1.0.149"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "83fc039473c5595ace860d8c4fafa220ff474b3fc6bfdb4293327f1a37e94d86"
+dependencies = [
+ "itoa",
+ "memchr",
+ "serde",
+ "serde_core",
+ "zmij",
+]
+
+[[package]]
+name = "syn"
+version = "2.0.114"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d4d107df263a3013ef9b1879b0df87d706ff80f65a86ea879bd9c31f9b307c2a"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
+[[package]]
+name = "systemd-unit-generator"
+version = "0.1.0"
+dependencies = [
+ "serde",
+ "serde_json",
+ "walkdir",
+]
+
+[[package]]
+name = "unicode-ident"
+version = "1.0.22"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9312f7c4f6ff9069b165498234ce8be658059c6728633667c526e27dc2cf1df5"
+
+[[package]]
+name = "walkdir"
+version = "2.5.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "29790946404f91d9c5d06f9874efddea1dc06c5efe94541a7d6863108e3a5e4b"
+dependencies = [
+ "same-file",
+ "winapi-util",
+]
+
+[[package]]
+name = "winapi-util"
+version = "0.1.11"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "c2a7b1c03c876122aa43f3020e6c3c3ee5c05081c9a00739faf7503aeba10d22"
+dependencies = [
+ "windows-sys",
+]
+
+[[package]]
+name = "windows-link"
+version = "0.2.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
+
+[[package]]
+name = "windows-sys"
+version = "0.61.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
+dependencies = [
+ "windows-link",
+]
+
+[[package]]
+name = "zmij"
+version = "1.0.14"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "bd8f3f50b848df28f887acb68e41201b5aea6bc8a8dacc00fb40635ff9a72fea"
diff --git a/nixos/lib/systemd-unit-generator-rust/Cargo.toml b/nixos/lib/systemd-unit-generator-rust/Cargo.toml
new file mode 100644
index 000000000000..1c42ff45b687
--- /dev/null
+++ b/nixos/lib/systemd-unit-generator-rust/Cargo.toml
@@ -0,0 +1,9 @@
+[package]
+name = "systemd-unit-generator"
+version = "0.1.0"
+edition = "2021"
+
+[dependencies]
+serde = { version = "1", features = ["derive"] }
+serde_json = "1"
+walkdir = "2"
diff --git a/nixos/lib/systemd-unit-generator-rust/default.nix b/nixos/lib/systemd-unit-generator-rust/default.nix
new file mode 100644
index 000000000000..1356a024e285
--- /dev/null
+++ b/nixos/lib/systemd-unit-generator-rust/default.nix
@@ -0,0 +1,19 @@
+{ rustPlatform }:
+
+rustPlatform.buildRustPackage {
+  pname = "systemd-unit-generator";
+  version = "0.1.0";
+
+  src = ./.;
+
+  cargoLock = {
+    lockFile = ./Cargo.lock;
+  };
+
+  # Don't run tests during build (there are none yet)
+  doCheck = false;
+
+  meta = {
+    description = "NixOS systemd unit generator written in Rust";
+  };
+}
diff --git a/nixos/lib/systemd-unit-generator-rust/src/main.rs b/nixos/lib/systemd-unit-generator-rust/src/main.rs
new file mode 100644
index 000000000000..39e723f024bd
--- /dev/null
+++ b/nixos/lib/systemd-unit-generator-rust/src/main.rs
@@ -0,0 +1,551 @@
+use serde::Deserialize;
+use std::collections::{HashMap, HashSet};
+use std::fs;
+use std::io;
+use std::os::unix::fs as unix_fs;
+use std::path::{Path, PathBuf};
+use std::time::Instant;
+
+/// Config represents the input configuration for unit generation
+#[derive(Debug, Deserialize)]
+#[serde(rename_all = "camelCase")]
+struct Config {
+    #[serde(default)]
+    out_dir: String,
+    type_dir: String,
+    package_source: String,
+    upstream_units: Vec<String>,
+    upstream_wants: Vec<String>,
+    packages: Vec<String>,
+    units_dropin: Vec<String>,     // asDropin strategy
+    units_autodetect: Vec<String>, // asDropinIfExists strategy
+    aliases: HashMap<String, Vec<String>>,
+    wanted_by: HashMap<String, Vec<String>>,
+    upheld_by: HashMap<String, Vec<String>>,
+    required_by: HashMap<String, Vec<String>>,
+    allow_collisions: bool,
+    is_system_type: bool,
+    #[serde(default)]
+    default_unit: String,
+    #[serde(default)]
+    ctrl_alt_del_unit: String,
+    lndir_path: String,
+    debug: bool,
+}
+
+static mut DEBUG: bool = false;
+
+fn log_debug(message: &str) {
+    unsafe {
+        if DEBUG {
+            eprintln!("[DEBUG] {}", message);
+        }
+    }
+}
+
+fn log_timing(phase: &str, start: Instant) {
+    unsafe {
+        if DEBUG {
+            let elapsed = start.elapsed();
+            eprintln!("[TIMING] {} took {:?}", phase, elapsed);
+        }
+    }
+}
+
+fn main() -> Result<(), Box<dyn std::error::Error>> {
+    let args: Vec<String> = std::env::args().collect();
+    
+    let mut config_file = String::new();
+    let mut out_dir_override = String::new();
+    
+    // Parse command line arguments
+    let mut i = 1;
+    while i < args.len() {
+        match args[i].as_str() {
+            "-config" => {
+                i += 1;
+                if i < args.len() {
+                    config_file = args[i].clone();
+                }
+            }
+            "-out" => {
+                i += 1;
+                if i < args.len() {
+                    out_dir_override = args[i].clone();
+                }
+            }
+            _ => {}
+        }
+        i += 1;
+    }
+    
+    if config_file.is_empty() {
+        eprintln!("Error: -config flag is required");
+        std::process::exit(1);
+    }
+    
+    let data = fs::read_to_string(&config_file)
+        .map_err(|e| format!("Error reading config file: {}", e))?;
+    
+    let mut cfg: Config = serde_json::from_str(&data)
+        .map_err(|e| format!("Error parsing config JSON: {}", e))?;
+    
+    // Override outDir if provided via command line
+    if !out_dir_override.is_empty() {
+        cfg.out_dir = out_dir_override;
+    }
+    
+    unsafe {
+        DEBUG = cfg.debug;
+    }
+    
+    let total_start = Instant::now();
+    generate_units(&cfg)?;
+    log_timing("Total execution", total_start);
+    
+    Ok(())
+}
+
+fn generate_units(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    // Create output directory
+    fs::create_dir_all(&cfg.out_dir)
+        .map_err(|e| format!("failed to create output directory: {}", e))?;
+    
+    // Phase 1: Copy upstream units
+    let start = Instant::now();
+    copy_upstream_units(cfg)?;
+    log_timing("Phase 1: Copy upstream units", start);
+    
+    // Phase 2: Copy upstream .wants links
+    let start = Instant::now();
+    copy_upstream_wants(cfg)?;
+    log_timing("Phase 2: Copy upstream .wants", start);
+    
+    // Phase 3: Symlink packages
+    let start = Instant::now();
+    symlink_packages(cfg)?;
+    log_timing("Phase 3: Symlink packages", start);
+    
+    // Phase 4: Handle units with autodetect strategy
+    let start = Instant::now();
+    handle_units_autodetect(cfg)?;
+    log_timing("Phase 4: Handle autodetect units", start);
+    
+    // Phase 5: Handle units with dropin strategy
+    let start = Instant::now();
+    handle_units_dropin(cfg)?;
+    log_timing("Phase 5: Handle dropin units", start);
+    
+    // Phase 6: Create aliases
+    let start = Instant::now();
+    create_aliases(cfg)?;
+    log_timing("Phase 6: Create aliases", start);
+    
+    // Phase 7: Create .wants/.upholds/.requires
+    let start = Instant::now();
+    create_dependencies(cfg)?;
+    log_timing("Phase 7: Create dependencies", start);
+    
+    // Phase 8: System-specific symlinks
+    if cfg.is_system_type {
+        let start = Instant::now();
+        create_system_symlinks(cfg)?;
+        log_timing("Phase 8: System symlinks", start);
+    }
+    
+    Ok(())
+}
+
+// Phase 1: Copy the upstream systemd units we're interested in
+fn copy_upstream_units(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    for unit_name in &cfg.upstream_units {
+        let fn_path = Path::new(&cfg.package_source)
+            .join("example/systemd")
+            .join(&cfg.type_dir)
+            .join(unit_name);
+        
+        log_debug(&format!("Processing upstream unit: {}", fn_path.display()));
+        
+        // Check if file exists
+        let metadata = fs::symlink_metadata(&fn_path)
+            .map_err(|e| format!("missing {}: {}", fn_path.display(), e))?;
+        
+        let out_path = Path::new(&cfg.out_dir).join(
+            fn_path.file_name().ok_or("invalid file name")?
+        );
+        
+        // Check if output file already exists (handle duplicates in upstream list)
+        if fs::symlink_metadata(&out_path).is_ok() {
+            log_debug(&format!("Skipping {} - already exists", out_path.display()));
+            continue;
+        }
+        
+        if metadata.is_symlink() {
+            // It's a symlink
+            let target = fs::read_link(&fn_path)
+                .map_err(|e| format!("failed to read symlink {}: {}", fn_path.display(), e))?;
+            
+            // Check if target starts with ../
+            let target_str = target.to_str().ok_or("invalid target path")?;
+            if target_str.starts_with("../") {
+                // Resolve to absolute path and create symlink to that
+                let abs_target = fs::canonicalize(&fn_path)
+                    .map_err(|e| format!("failed to resolve symlink {}: {}", fn_path.display(), e))?;
+                unix_fs::symlink(&abs_target, &out_path)
+                    .map_err(|e| format!("failed to create symlink {} -> {}: {}", out_path.display(), abs_target.display(), e))?;
+            } else {
+                // Copy symlink as-is
+                unix_fs::symlink(&target, &out_path)
+                    .map_err(|e| format!("failed to copy symlink {}: {}", fn_path.display(), e))?;
+            }
+        } else {
+            // Regular file/directory - create symlink to it
+            unix_fs::symlink(&fn_path, &out_path)
+                .map_err(|e| format!("failed to symlink {}: {}", fn_path.display(), e))?;
+        }
+    }
+    Ok(())
+}
+
+// Phase 2: Copy .wants links
+fn copy_upstream_wants(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    for want_name in &cfg.upstream_wants {
+        let want_dir = Path::new(&cfg.package_source)
+            .join("example/systemd")
+            .join(&cfg.type_dir)
+            .join(want_name);
+        
+        log_debug(&format!("Processing upstream want: {}", want_dir.display()));
+        
+        // Check if directory exists
+        fs::metadata(&want_dir)
+            .map_err(|e| format!("missing {}: {}", want_dir.display(), e))?;
+        
+        let out_want_dir = Path::new(&cfg.out_dir).join(
+            want_dir.file_name().ok_or("invalid directory name")?
+        );
+        fs::create_dir(&out_want_dir)
+            .map_err(|e| format!("failed to create directory {}: {}", out_want_dir.display(), e))?;
+        
+        // Iterate over files in the .wants directory
+        let entries = fs::read_dir(&want_dir)
+            .map_err(|e| format!("failed to read directory {}: {}", want_dir.display(), e))?;
+        
+        for entry in entries {
+            let entry = entry?;
+            let src_link_path = entry.path();
+            let dst_link_path = out_want_dir.join(entry.file_name());
+            
+            // Check if it's a symlink
+            let metadata = fs::symlink_metadata(&src_link_path)
+                .map_err(|e| format!("failed to stat {}: {}", src_link_path.display(), e))?;
+            
+            if metadata.is_symlink() {
+                // It's a symlink - copy it
+                let target = fs::read_link(&src_link_path)
+                    .map_err(|e| format!("failed to read symlink {}: {}", src_link_path.display(), e))?;
+                
+                unix_fs::symlink(&target, &dst_link_path)
+                    .map_err(|e| format!("failed to copy symlink {}: {}", src_link_path.display(), e))?;
+                
+                // Check if target exists, if not remove the symlink (prevent dangling unit links)
+                if fs::metadata(&dst_link_path).is_err() {
+                    let _ = fs::remove_file(&dst_link_path);
+                }
+            } else {
+                // It's a regular file - copy it
+                fs::copy(&src_link_path, &dst_link_path)
+                    .map_err(|e| format!("failed to copy {}: {}", src_link_path.display(), e))?;
+                
+                // Preserve permissions
+                let permissions = metadata.permissions();
+                fs::set_permissions(&dst_link_path, permissions)
+                    .map_err(|e| format!("failed to chmod {}: {}", dst_link_path.display(), e))?;
+            }
+        }
+    }
+    Ok(())
+}
+
+// Phase 3: Symlink all units provided in systemd.packages
+fn symlink_packages(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    // Deduplicate packages
+    let unique_pkgs: HashSet<_> = cfg.packages.iter().collect();
+    
+    for pkg in unique_pkgs {
+        log_debug(&format!("Processing package: {}", pkg));
+        
+        // Check both etc/systemd and lib/systemd directories
+        let dirs = vec![
+            Path::new(pkg).join("etc/systemd").join(&cfg.type_dir),
+            Path::new(pkg).join("lib/systemd").join(&cfg.type_dir),
+        ];
+        
+        for dir in dirs {
+            let entries = match fs::read_dir(&dir) {
+                Ok(e) => e,
+                Err(_) => continue, // Directory might not exist, skip
+            };
+            
+            for entry in entries {
+                let entry = entry?;
+                let fn_path = entry.path();
+                let file_name = entry.file_name();
+                let file_name_str = file_name.to_string_lossy();
+                
+                // Skip .wants directories
+                if file_name_str.ends_with(".wants") {
+                    continue;
+                }
+                
+                let metadata = entry.metadata()?;
+                
+                if metadata.is_dir() {
+                    // Use lndir for directories
+                    let target_dir = Path::new(&cfg.out_dir).join(&file_name);
+                    fs::create_dir_all(&target_dir)
+                        .map_err(|e| format!("failed to create directory {}: {}", target_dir.display(), e))?;
+                    lndir(&fn_path, &target_dir)?;
+                } else {
+                    // Symlink file
+                    let out_path = Path::new(&cfg.out_dir).join(&file_name);
+                    match unix_fs::symlink(&fn_path, &out_path) {
+                        Ok(_) => {},
+                        Err(e) if e.kind() == io::ErrorKind::AlreadyExists => {},
+                        Err(e) => return Err(format!("failed to symlink {}: {}", fn_path.display(), e).into()),
+                    }
+                }
+            }
+        }
+    }
+    Ok(())
+}
+
+// Phase 4: Handle units with asDropinIfExists strategy
+fn handle_units_autodetect(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    for unit_path in &cfg.units_autodetect {
+        log_debug(&format!("Processing autodetect unit: {}", unit_path));
+        
+        let entries = fs::read_dir(unit_path)
+            .map_err(|e| format!("failed to read unit directory {}: {}", unit_path, e))?;
+        
+        let entries: Vec<_> = entries.collect::<Result<_, _>>()?;
+        if entries.is_empty() {
+            continue;
+        }
+        
+        // Warn if multiple files in directory
+        if entries.len() > 1 {
+            eprintln!(
+                "Warning: unit directory {} contains {} files, only processing first: {}",
+                unit_path,
+                entries.len(),
+                entries[0].file_name().to_string_lossy()
+            );
+        }
+        
+        let fn_name = entries[0].file_name();
+        let out_path = Path::new(&cfg.out_dir).join(&fn_name);
+        let unit_file = Path::new(unit_path).join(&fn_name);
+        
+        // Check if unit already exists in output
+        if fs::symlink_metadata(&out_path).is_ok() {
+            // Unit exists - check if it's /dev/null
+            let target = fs::canonicalize(&unit_file)
+                .map_err(|e| format!("failed to resolve {}: {}", unit_file.display(), e))?;
+            
+            if target == Path::new("/dev/null") {
+                // Remove existing and link to /dev/null
+                let _ = fs::remove_file(&out_path);
+                unix_fs::symlink("/dev/null", &out_path)
+                    .map_err(|e| format!("failed to symlink to /dev/null: {}", e))?;
+            } else {
+                if cfg.allow_collisions {
+                    // Create drop-in directory
+                    let dropin_dir = Path::new(&cfg.out_dir).join(format!("{}.d", fn_name.to_string_lossy()));
+                    fs::create_dir_all(&dropin_dir)
+                        .map_err(|e| format!("failed to create dropin dir {}: {}", dropin_dir.display(), e))?;
+                    let override_conf = dropin_dir.join("overrides.conf");
+                    match unix_fs::symlink(&unit_file, &override_conf) {
+                        Ok(_) => {},
+                        Err(e) if e.kind() == io::ErrorKind::AlreadyExists => {},
+                        Err(e) => return Err(format!("failed to create override: {}", e).into()),
+                    }
+                } else {
+                    return Err(format!("Found multiple derivations configuring {}!", fn_name.to_string_lossy()).into());
+                }
+            }
+        } else {
+            // Unit doesn't exist - create symlink
+            unix_fs::symlink(&unit_file, &out_path)
+                .map_err(|e| format!("failed to symlink unit {}: {}", fn_name.to_string_lossy(), e))?;
+        }
+    }
+    Ok(())
+}
+
+// Phase 5: Handle units with asDropin strategy
+fn handle_units_dropin(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    for unit_path in &cfg.units_dropin {
+        log_debug(&format!("Processing dropin unit: {}", unit_path));
+        
+        let entries = fs::read_dir(unit_path)
+            .map_err(|e| format!("failed to read unit directory {}: {}", unit_path, e))?;
+        
+        let entries: Vec<_> = entries.collect::<Result<_, _>>()?;
+        if entries.is_empty() {
+            continue;
+        }
+        
+        // Warn if multiple files in directory
+        if entries.len() > 1 {
+            eprintln!(
+                "Warning: dropin directory {} contains {} files, only processing first: {}",
+                unit_path,
+                entries.len(),
+                entries[0].file_name().to_string_lossy()
+            );
+        }
+        
+        let fn_name = entries[0].file_name();
+        let unit_file = Path::new(unit_path).join(&fn_name);
+        
+        // Create drop-in directory
+        let dropin_dir = Path::new(&cfg.out_dir).join(format!("{}.d", fn_name.to_string_lossy()));
+        fs::create_dir_all(&dropin_dir)
+            .map_err(|e| format!("failed to create dropin dir {}: {}", dropin_dir.display(), e))?;
+        
+        // Create overrides.conf symlink
+        let override_conf = dropin_dir.join("overrides.conf");
+        match unix_fs::symlink(&unit_file, &override_conf) {
+            Ok(_) => {},
+            Err(e) if e.kind() == io::ErrorKind::AlreadyExists => {},
+            Err(e) => return Err(format!("failed to create override: {}", e).into()),
+        }
+    }
+    Ok(())
+}
+
+// Phase 6: Create service aliases
+fn create_aliases(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    for (unit_name, aliases) in &cfg.aliases {
+        for alias in aliases {
+            log_debug(&format!("Creating alias: {} -> {}", alias, unit_name));
+            
+            let out_path = Path::new(&cfg.out_dir).join(alias);
+            // Remove existing symlink if present
+            let _ = fs::remove_file(&out_path);
+            unix_fs::symlink(unit_name, &out_path)
+                .map_err(|e| format!("failed to create alias {} -> {}: {}", alias, unit_name, e))?;
+        }
+    }
+    Ok(())
+}
+
+// Phase 7: Create .wants/.upholds/.requires symlinks
+fn create_dependencies(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    // Handle .wants
+    for (unit_name, targets) in &cfg.wanted_by {
+        for target in targets {
+            log_debug(&format!("Creating .wants: {}.wants/{}", target, unit_name));
+            
+            let wants_dir = Path::new(&cfg.out_dir).join(format!("{}.wants", target));
+            fs::create_dir_all(&wants_dir)
+                .map_err(|e| format!("failed to create .wants dir: {}", e))?;
+            
+            let link_path = wants_dir.join(unit_name);
+            let link_target = format!("../{}", unit_name);
+            let _ = fs::remove_file(&link_path);
+            unix_fs::symlink(&link_target, &link_path)
+                .map_err(|e| format!("failed to create .wants symlink: {}", e))?;
+        }
+    }
+    
+    // Handle .upholds
+    for (unit_name, targets) in &cfg.upheld_by {
+        for target in targets {
+            log_debug(&format!("Creating .upholds: {}.upholds/{}", target, unit_name));
+            
+            let upholds_dir = Path::new(&cfg.out_dir).join(format!("{}.upholds", target));
+            fs::create_dir_all(&upholds_dir)
+                .map_err(|e| format!("failed to create .upholds dir: {}", e))?;
+            
+            let link_path = upholds_dir.join(unit_name);
+            let link_target = format!("../{}", unit_name);
+            let _ = fs::remove_file(&link_path);
+            unix_fs::symlink(&link_target, &link_path)
+                .map_err(|e| format!("failed to create .upholds symlink: {}", e))?;
+        }
+    }
+    
+    // Handle .requires
+    for (unit_name, targets) in &cfg.required_by {
+        for target in targets {
+            log_debug(&format!("Creating .requires: {}.requires/{}", target, unit_name));
+            
+            let requires_dir = Path::new(&cfg.out_dir).join(format!("{}.requires", target));
+            fs::create_dir_all(&requires_dir)
+                .map_err(|e| format!("failed to create .requires dir: {}", e))?;
+            
+            let link_path = requires_dir.join(unit_name);
+            let link_target = format!("../{}", unit_name);
+            let _ = fs::remove_file(&link_path);
+            unix_fs::symlink(&link_target, &link_path)
+                .map_err(|e| format!("failed to create .requires symlink: {}", e))?;
+        }
+    }
+    
+    Ok(())
+}
+
+// Phase 8: Create system-specific symlinks
+fn create_system_symlinks(cfg: &Config) -> Result<(), Box<dyn std::error::Error>> {
+    if !cfg.default_unit.is_empty() {
+        log_debug(&format!("Creating default.target -> {}", cfg.default_unit));
+        let out_path = Path::new(&cfg.out_dir).join("default.target");
+        unix_fs::symlink(&cfg.default_unit, &out_path)
+            .map_err(|e| format!("failed to create default.target: {}", e))?;
+    }
+    
+    if !cfg.ctrl_alt_del_unit.is_empty() {
+        log_debug(&format!("Creating ctrl-alt-del.target -> {}", cfg.ctrl_alt_del_unit));
+        let out_path = Path::new(&cfg.out_dir).join("ctrl-alt-del.target");
+        unix_fs::symlink(&cfg.ctrl_alt_del_unit, &out_path)
+            .map_err(|e| format!("failed to create ctrl-alt-del.target: {}", e))?;
+    }
+    
+    // Create multi-user.target.wants/remote-fs.target
+    let wants_dir = Path::new(&cfg.out_dir).join("multi-user.target.wants");
+    fs::create_dir_all(&wants_dir)
+        .map_err(|e| format!("failed to create multi-user.target.wants: {}", e))?;
+    let link_path = wants_dir.join("remote-fs.target");
+    unix_fs::symlink("../remote-fs.target", &link_path)
+        .map_err(|e| format!("failed to create remote-fs.target link: {}", e))?;
+    
+    Ok(())
+}
+
+// lndir implements the xorg lndir functionality natively
+// Recursively creates directories, and symlinks files from src to dst
+fn lndir(src: &Path, dst: &Path) -> Result<(), Box<dyn std::error::Error>> {
+    for entry in walkdir::WalkDir::new(src) {
+        let entry = entry?;
+        let path = entry.path();
+        
+        // Skip the root directory itself
+        if path == src {
+            continue;
+        }
+        
+        let rel_path = path.strip_prefix(src)?;
+        let dst_path = dst.join(rel_path);
+        
+        if entry.file_type().is_dir() {
+            fs::create_dir_all(&dst_path)?;
+        } else {
+            // Create symlink to the source file
+            unix_fs::symlink(path, &dst_path)?;
+        }
+    }
+    Ok(())
+}
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6806881d53ea..8757f07de9f7 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -254,6 +254,25 @@ in
 
           The Go implementation is experimental. By keeping this disabled,
           you help test it automatically while using the stable bash version.
+          
+          Note: This option is mutually exclusive with useRustImpl.
+        '';
+      };
+
+      useRustImpl = mkEnableOption "" // {
+        default = false;
+        description = ''
+          Whether to use the Rust-based systemd unit generator
+          for the final output instead of the bash implementation.
+
+          When enabled (true):
+          - Use the Rust implementation for the final output (comparable speed to Go)
+          - Does not build the bash implementation anymore
+
+          The Rust implementation maintains feature parity with the Go version
+          and is aligned with the systemd team's language preferences.
+          
+          Note: This option is mutually exclusive with useGoImpl.
         '';
       };
 
@@ -557,7 +576,12 @@ in
       ++ (mkMountNetOnlineWarns "automount" cfg.automounts)
       ++ (mkNetOnlineWarns "slice" cfg.slices);
 
-    assertions = concatLists (
+    assertions = [
+      {
+        assertion = !(cfg.unitGenerator.useGoImpl && cfg.unitGenerator.useRustImpl);
+        message = "systemd.unitGenerator.useGoImpl and systemd.unitGenerator.useRustImpl are mutually exclusive. Please enable only one.";
+      }
+    ] ++ concatLists (
       mapAttrsToList (
         name: service:
         map
