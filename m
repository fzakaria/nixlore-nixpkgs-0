From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yabridgectl: migrate to by-name, remove override from top-level
Date: Thu, 29 Jan 2026 19:12:48 +0000
Message-ID: <485114.patch.9e4f7c4ad4f3@nixpkgs.nixlore.dev>
In-Reply-To: <485114@nixpkgs.nixlore.dev>
References: <485114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485114/commits/9e4f7c4ad4f386b2a1ecff1bf56c2f35b3247505
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chainloader-from-nix-profiles.patch       | 72 +++++++++++++++++++
 pkgs/by-name/ya/yabridgectl/package.nix       | 51 +++++++++++++
 .../remove-dependency-verification.patch      | 19 +++++
 .../chainloader-from-nix-profiles.patch       | 72 -------------------
 pkgs/tools/audio/yabridgectl/default.nix      | 48 -------------
 .../remove-dependency-verification.patch      | 19 -----
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 142 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/ya/yabridgectl/chainloader-from-nix-profiles.patch
 create mode 100644 pkgs/by-name/ya/yabridgectl/package.nix
 create mode 100644 pkgs/by-name/ya/yabridgectl/remove-dependency-verification.patch
 delete mode 100644 pkgs/tools/audio/yabridgectl/chainloader-from-nix-profiles.patch
 delete mode 100644 pkgs/tools/audio/yabridgectl/default.nix
 delete mode 100644 pkgs/tools/audio/yabridgectl/remove-dependency-verification.patch

diff --git a/pkgs/by-name/ya/yabridgectl/chainloader-from-nix-profiles.patch b/pkgs/by-name/ya/yabridgectl/chainloader-from-nix-profiles.patch
new file mode 100644
index 000000000000..763b4a67a3b6
--- /dev/null
+++ b/pkgs/by-name/ya/yabridgectl/chainloader-from-nix-profiles.patch
@@ -0,0 +1,72 @@
+diff --git a/tools/yabridgectl/src/config.rs b/tools/yabridgectl/src/config.rs
+index d948beff..9b3f9ffb 100644
+--- a/tools/yabridgectl/src/config.rs
++++ b/tools/yabridgectl/src/config.rs
+@@ -22,6 +22,7 @@ use serde_derive::{Deserialize, Serialize};
+ use std::collections::{BTreeMap, BTreeSet, HashSet};
+ use std::env;
+ use std::fs;
++use std::iter;
+ use std::path::{Path, PathBuf};
+ use which::which;
+ use xdg::BaseDirectories;
+@@ -225,34 +226,27 @@ impl Config {
+                 }
+             }
+             None => {
+-                // Search in the system library locations and in `~/.local/share/yabridge` if no
+-                // path was set explicitely. We'll also search through `/usr/local/lib` just in case
+-                // but since we advocate against installing yabridge there we won't list this path
+-                // in the error message when `libyabridge-chainloader-vst2.so` can't be found.
+-                let system_path = Path::new("/usr/lib");
++                // Search through NIX_PROFILES & data home directory if no path was set explicitly.
++                // NIX_PROFILES is iterated in reverse from the most specific (the user profile) to
++                // the least specific (the system profile).
++                let nix_profiles = env::var("NIX_PROFILES");
+                 let user_path = xdg_dirs.get_data_home();
+-                let lib_directories = [
+-                    system_path,
+-                    // Used on Debian based distros
+-                    Path::new("/usr/lib/x86_64-linux-gnu"),
+-                    // Used on Fedora
+-                    Path::new("/usr/lib64"),
+-                    Path::new("/usr/local/lib"),
+-                    Path::new("/usr/local/lib/x86_64-linux-gnu"),
+-                    Path::new("/usr/local/lib64"),
+-                    &user_path,
+-                ];
++                let lib_directories = nix_profiles.iter()
++                    .flat_map(|profiles| profiles.split(' ')
++                              .rev()
++                              .map(|profile| Path::new(profile).join("lib")))
++                    .chain(iter::once(user_path.clone()));
++
+                 let mut candidates = lib_directories
+-                    .iter()
+                     .map(|directory| directory.join(VST2_CHAINLOADER_NAME));
++
+                 match candidates.find(|directory| directory.exists()) {
+                     Some(candidate) => candidate,
+                     _ => {
+                         return Err(anyhow!(
+-                            "Could not find '{}' in either '{}' or '{}'. You can override the \
++                            "Could not find '{}' through 'NIX_PROFILES' or '{}'. You can override the \
+                              default search path using 'yabridgectl set --path=<path>'.",
+                             VST2_CHAINLOADER_NAME,
+-                            system_path.display(),
+                             user_path.display()
+                         ));
+                     }
+diff --git a/tools/yabridgectl/src/main.rs b/tools/yabridgectl/src/main.rs
+index e66ef0da..bfe9c8bf 100644
+--- a/tools/yabridgectl/src/main.rs
++++ b/tools/yabridgectl/src/main.rs
+@@ -134,7 +134,7 @@ fn main() -> Result<()> {
+                         .long_help(
+                             "Path to the directory containing \
+                              'libyabridge-chainloader-{clap,vst2,vst3}.so'. If this is not set, \
+-                             then yabridgectl will look in both '/usr/lib' and \
++                             then yabridgectl will look through 'NIX_PROFILES' and \
+                              '~/.local/share/yabridge' by default.",
+                         )
+                         .value_parser(parse_directory_path)
diff --git a/pkgs/by-name/ya/yabridgectl/package.nix b/pkgs/by-name/ya/yabridgectl/package.nix
new file mode 100644
index 000000000000..55f76a5e178c
--- /dev/null
+++ b/pkgs/by-name/ya/yabridgectl/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  yabridge,
+  makeWrapper,
+  wineWowPackages,
+}:
+
+let
+  wine = wineWowPackages.yabridge;
+in
+rustPlatform.buildRustPackage {
+  pname = "yabridgectl";
+  version = yabridge.version;
+
+  src = yabridge.src;
+  sourceRoot = "${yabridge.src.name}/tools/yabridgectl";
+
+  cargoHash = "sha256-VcBQxKjjs9ESJrE4F1kxEp4ah3j9jiNPq/Kdz/qPvro=";
+
+  patches = [
+    # Patch yabridgectl to search for the chainloader through NIX_PROFILES
+    ./chainloader-from-nix-profiles.patch
+
+    # Dependencies are hardcoded in yabridge, so the check is unnecessary and likely incorrect
+    ./remove-dependency-verification.patch
+  ];
+
+  patchFlags = [ "-p3" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/yabridgectl" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          wine # winedump
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Small, optional utility to help set up and update yabridge for several directories at once";
+    homepage = "${yabridge.src.meta.homepage}/tree/${yabridge.version}/tools/yabridgectl";
+    changelog = yabridge.meta.changelog;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+    platforms = yabridge.meta.platforms;
+    mainProgram = "yabridgectl";
+  };
+}
diff --git a/pkgs/by-name/ya/yabridgectl/remove-dependency-verification.patch b/pkgs/by-name/ya/yabridgectl/remove-dependency-verification.patch
new file mode 100644
index 000000000000..d320e489eec6
--- /dev/null
+++ b/pkgs/by-name/ya/yabridgectl/remove-dependency-verification.patch
@@ -0,0 +1,19 @@
+diff --git a/tools/yabridgectl/src/actions.rs b/tools/yabridgectl/src/actions.rs
+index 6a8be858..5ce5e460 100644
+--- a/tools/yabridgectl/src/actions.rs
++++ b/tools/yabridgectl/src/actions.rs
+@@ -847,14 +847,6 @@ pub fn do_sync(config: &mut Config, options: &SyncOptions) -> Result<()> {
+     // be the case if we get to this point though.
+     verify_path_setup()?;
+ 
+-    // This check is only performed once per combination of Wine and yabridge versions
+-    verify_wine_setup(config)?;
+-
+-    // Yabridge uses D-Bus notifications to relay important information when something's very wrong,
+-    // so we'll check whether `libdbus-1.so` is available (even though it would be very odd if it
+-    // isn't)
+-    verify_external_dependencies()?;
+-
+     Ok(())
+ }
+ 
diff --git a/pkgs/tools/audio/yabridgectl/chainloader-from-nix-profiles.patch b/pkgs/tools/audio/yabridgectl/chainloader-from-nix-profiles.patch
deleted file mode 100644
index 763b4a67a3b6..000000000000
--- a/pkgs/tools/audio/yabridgectl/chainloader-from-nix-profiles.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-diff --git a/tools/yabridgectl/src/config.rs b/tools/yabridgectl/src/config.rs
-index d948beff..9b3f9ffb 100644
---- a/tools/yabridgectl/src/config.rs
-+++ b/tools/yabridgectl/src/config.rs
-@@ -22,6 +22,7 @@ use serde_derive::{Deserialize, Serialize};
- use std::collections::{BTreeMap, BTreeSet, HashSet};
- use std::env;
- use std::fs;
-+use std::iter;
- use std::path::{Path, PathBuf};
- use which::which;
- use xdg::BaseDirectories;
-@@ -225,34 +226,27 @@ impl Config {
-                 }
-             }
-             None => {
--                // Search in the system library locations and in `~/.local/share/yabridge` if no
--                // path was set explicitely. We'll also search through `/usr/local/lib` just in case
--                // but since we advocate against installing yabridge there we won't list this path
--                // in the error message when `libyabridge-chainloader-vst2.so` can't be found.
--                let system_path = Path::new("/usr/lib");
-+                // Search through NIX_PROFILES & data home directory if no path was set explicitly.
-+                // NIX_PROFILES is iterated in reverse from the most specific (the user profile) to
-+                // the least specific (the system profile).
-+                let nix_profiles = env::var("NIX_PROFILES");
-                 let user_path = xdg_dirs.get_data_home();
--                let lib_directories = [
--                    system_path,
--                    // Used on Debian based distros
--                    Path::new("/usr/lib/x86_64-linux-gnu"),
--                    // Used on Fedora
--                    Path::new("/usr/lib64"),
--                    Path::new("/usr/local/lib"),
--                    Path::new("/usr/local/lib/x86_64-linux-gnu"),
--                    Path::new("/usr/local/lib64"),
--                    &user_path,
--                ];
-+                let lib_directories = nix_profiles.iter()
-+                    .flat_map(|profiles| profiles.split(' ')
-+                              .rev()
-+                              .map(|profile| Path::new(profile).join("lib")))
-+                    .chain(iter::once(user_path.clone()));
-+
-                 let mut candidates = lib_directories
--                    .iter()
-                     .map(|directory| directory.join(VST2_CHAINLOADER_NAME));
-+
-                 match candidates.find(|directory| directory.exists()) {
-                     Some(candidate) => candidate,
-                     _ => {
-                         return Err(anyhow!(
--                            "Could not find '{}' in either '{}' or '{}'. You can override the \
-+                            "Could not find '{}' through 'NIX_PROFILES' or '{}'. You can override the \
-                              default search path using 'yabridgectl set --path=<path>'.",
-                             VST2_CHAINLOADER_NAME,
--                            system_path.display(),
-                             user_path.display()
-                         ));
-                     }
-diff --git a/tools/yabridgectl/src/main.rs b/tools/yabridgectl/src/main.rs
-index e66ef0da..bfe9c8bf 100644
---- a/tools/yabridgectl/src/main.rs
-+++ b/tools/yabridgectl/src/main.rs
-@@ -134,7 +134,7 @@ fn main() -> Result<()> {
-                         .long_help(
-                             "Path to the directory containing \
-                              'libyabridge-chainloader-{clap,vst2,vst3}.so'. If this is not set, \
--                             then yabridgectl will look in both '/usr/lib' and \
-+                             then yabridgectl will look through 'NIX_PROFILES' and \
-                              '~/.local/share/yabridge' by default.",
-                         )
-                         .value_parser(parse_directory_path)
diff --git a/pkgs/tools/audio/yabridgectl/default.nix b/pkgs/tools/audio/yabridgectl/default.nix
deleted file mode 100644
index aba3c158d691..000000000000
--- a/pkgs/tools/audio/yabridgectl/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  yabridge,
-  makeWrapper,
-  wine,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "yabridgectl";
-  version = yabridge.version;
-
-  src = yabridge.src;
-  sourceRoot = "${yabridge.src.name}/tools/yabridgectl";
-
-  cargoHash = "sha256-VcBQxKjjs9ESJrE4F1kxEp4ah3j9jiNPq/Kdz/qPvro=";
-
-  patches = [
-    # Patch yabridgectl to search for the chainloader through NIX_PROFILES
-    ./chainloader-from-nix-profiles.patch
-
-    # Dependencies are hardcoded in yabridge, so the check is unnecessary and likely incorrect
-    ./remove-dependency-verification.patch
-  ];
-
-  patchFlags = [ "-p3" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postFixup = ''
-    wrapProgram "$out/bin/yabridgectl" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          wine # winedump
-        ]
-      }
-  '';
-
-  meta = {
-    description = "Small, optional utility to help set up and update yabridge for several directories at once";
-    homepage = "${yabridge.src.meta.homepage}/tree/${yabridge.version}/tools/yabridgectl";
-    changelog = yabridge.meta.changelog;
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-    platforms = yabridge.meta.platforms;
-    mainProgram = "yabridgectl";
-  };
-}
diff --git a/pkgs/tools/audio/yabridgectl/remove-dependency-verification.patch b/pkgs/tools/audio/yabridgectl/remove-dependency-verification.patch
deleted file mode 100644
index d320e489eec6..000000000000
--- a/pkgs/tools/audio/yabridgectl/remove-dependency-verification.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/tools/yabridgectl/src/actions.rs b/tools/yabridgectl/src/actions.rs
-index 6a8be858..5ce5e460 100644
---- a/tools/yabridgectl/src/actions.rs
-+++ b/tools/yabridgectl/src/actions.rs
-@@ -847,14 +847,6 @@ pub fn do_sync(config: &mut Config, options: &SyncOptions) -> Result<()> {
-     // be the case if we get to this point though.
-     verify_path_setup()?;
- 
--    // This check is only performed once per combination of Wine and yabridge versions
--    verify_wine_setup(config)?;
--
--    // Yabridge uses D-Bus notifications to relay important information when something's very wrong,
--    // so we'll check whether `libdbus-1.so` is available (even though it would be very odd if it
--    // isn't)
--    verify_external_dependencies()?;
--
-     Ok(())
- }
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 852ce9e6ce50..0ea3602a5cc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1081,10 +1081,6 @@ with pkgs;
     };
   };
 
-  yabridgectl = callPackage ../tools/audio/yabridgectl {
-    wine = wineWowPackages.yabridge;
-  };
-
   ### APPLICATIONS/VERSION-MANAGEMENT
 
   # The full-featured Git.
