From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] martin: replace prebuilt maplibre-native
Date: Sat, 28 Nov 2026 07:28:37 +0000
Message-ID: <594465.patch.46caf416129c@nixpkgs.nixlore.dev>
In-Reply-To: <594465@nixpkgs.nixlore.dev>
References: <594465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594465/commits/46caf416129c0bae8736d2944e900b587c34d4eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the newly created maplibre-native package in Nixpkgs instead.

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
(cherry picked from commit 48b4a6eede6506e23cc5b627a631b89ff242c406)
---
 .../ma/martin/maplibre-native-system.patch    | 50 ++++++++++++++++
 pkgs/by-name/ma/martin/package.nix            | 60 ++++---------------
 2 files changed, 62 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ma/martin/maplibre-native-system.patch

diff --git a/pkgs/by-name/ma/martin/maplibre-native-system.patch b/pkgs/by-name/ma/martin/maplibre-native-system.patch
new file mode 100644
index 000000000000..9405feedb1ab
--- /dev/null
+++ b/pkgs/by-name/ma/martin/maplibre-native-system.patch
@@ -0,0 +1,50 @@
+--- a/build.rs
++++ b/build.rs
+@@ -415,6 +415,16 @@ fn bundle_precompiled() -> Info {
+     Info { lib_name, include_dirs, cpp_root }
+ }
+ 
++/// `pkg-config --cflags --libs mbgl-core`, split into its flags.
++fn mbgl_core_flags() -> Vec<String> {
++    let output = Command::new(env::var("PKG_CONFIG").unwrap_or("pkg-config".to_string()))
++        .args(["--cflags", "--libs", "mbgl-core"])
++        .output()
++        .unwrap();
++    assert!(output.status.success(), "{}", String::from_utf8_lossy(&output.stderr));
++    String::from_utf8(output.stdout).unwrap().split_whitespace().map(str::to_owned).collect()
++}
++
+ fn clone_repository<P: AsRef<Path>>(
+     clone_dir: P,
+     folder_name: &str,
+@@ -668,9 +678,9 @@ fn build_mln() {
+     let info = if precompiled {
+         bundle_precompiled()
+     } else if system_lib {
+-        // Using pkg config
+-        // let mut cfg = pkg_config::Config::new();
+-        panic!("Not implemented")
++        let flags = mbgl_core_flags();
++        let include_dirs = flags.iter().filter_map(|f| f.strip_prefix("-I")).map(PathBuf::from);
++        Info { lib_name: "mbgl-core".to_string(), include_dirs: include_dirs.collect(), cpp_root: PathBuf::new() }
+     } else {
+         const MAPLIBRE_NATIVE_DIR_NAME: &str = "maplibre-native";
+         let respository_dir = if local_repository.is_empty() {
+@@ -710,7 +720,16 @@ fn build_mln() {
+         precompiled || source_core_uses_ndebug,
+     );
+     let is_apple = target_os == "macos" || target_os == "ios";
+-    if !amalgam_lib {
++    if system_lib {
++        // After the bridge and `mbgl-core`, which `build_bridge` links.
++        for flag in mbgl_core_flags() {
++            if let Some(dir) = flag.strip_prefix("-L") {
++                println!("cargo:rustc-link-search=native={dir}");
++            } else if let Some(lib) = flag.strip_prefix("-l").filter(|lib| *lib != "mbgl-core") {
++                println!("cargo:rustc-link-lib={lib}");
++            }
++        }
++    } else if !amalgam_lib {
+         // The dependent libs are not bundled in the core lib, so we have to link manually
+         // Required for mlt-cpp. Cpp root link search was already added above
+         println!(
diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index e980864b1f27..e1f1c6ccbe5a 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -2,15 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchurl,
   buildNpmPackage,
   rustPlatform,
   pkg-config,
 
   aws-lc,
-  curl,
-  libuv,
-  libz,
+  maplibre-native,
   openssl,
   sqlite,
   zstd,
@@ -20,36 +17,6 @@
   nix-update-script,
 }:
 
-let
-  # check package.metadata.mln in https://github.com/maplibre/maplibre-native-rs/blob/main/Cargo.toml
-  mlnRelease = "core-fa8a9c8e3261ce64940127aecc1d52f540c21c57";
-  mlnHeaders = fetchurl {
-    url = "https://github.com/maplibre/maplibre-native/releases/download/${mlnRelease}/maplibre-native-headers.tar.gz";
-    hash = "sha256-SqZaqePNbqBZoUgMJIsZf0zqKc8EAwInYNRciv/jX1A=";
-  };
-  mlnLibrary = fetchurl (
-    let
-      sources = {
-        aarch64-linux = {
-          url = "https://github.com/maplibre/maplibre-native/releases/download/${mlnRelease}/libmaplibre-native-core-amalgam-linux-arm64-vulkan.a";
-          hash = "sha256-iug/ZEIoM0LUczPkVbzVelILoc1uzsM519V2em7Va4U=";
-        };
-        x86_64-linux = {
-          url = "https://github.com/maplibre/maplibre-native/releases/download/${mlnRelease}/libmaplibre-native-core-amalgam-linux-x64-vulkan.a";
-          hash = "sha256-FoUFDoUw+eM/aaXMfO7iuoUrv8gUGVdBW1tiqxjYCbI=";
-        };
-      };
-    in
-    sources.${stdenv.hostPlatform.system}
-    // {
-      downloadToTemp = true;
-      recursiveHash = true;
-      postFetch = ''
-        install -Dm644 $downloadedFile $out/libmbgl-core-amalgam.a
-      '';
-    }
-  );
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "martin";
   version = "1.16.1";
@@ -98,6 +65,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
+  # Fill in the missing implementation of the maplibre_native crate's
+  # `MLN_SYSTEM` (see env below), with pkg-config. To be replaced by the
+  # upstream version:
+  # https://github.com/maplibre/maplibre-native-rs/pull/310
+  postPatch = ''
+    patch -p1 -d "$cargoDepsCopy"/source-registry-0/maplibre_native-* < ${./maplibre-native-system.patch}
+  '';
+
   preBuild = ''
     rm -rf martin/martin-ui/dist
     cp -r ${finalAttrs.webui} martin/martin-ui/dist
@@ -107,9 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     aws-lc
-    curl
-    libuv
-    libz
+    maplibre-native
     openssl
     sqlite
     zstd
@@ -135,9 +108,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   env = {
-    MLN_PRECOMPILE = 1;
-    MLN_CORE_LIBRARY_PATH = "${mlnLibrary}/libmbgl-core-amalgam.a";
-    MLN_CORE_LIBRARY_HEADERS_PATH = "${mlnHeaders}";
+    MLN_SYSTEM = 1;
   };
 
   passthru.updateScript = nix-update-script {
@@ -157,13 +128,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         asl20
       ];
     teams = [ lib.teams.geospatial ];
-    sourceProvenance = with lib.sourceTypes; [
-      binaryNativeCode # maplibre-native
-      fromSource
-    ];
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.unix;
   };
 })
