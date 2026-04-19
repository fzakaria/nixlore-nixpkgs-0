From: "Dominik Schwaiger" <mail@dominik-schwaiger.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustup-toolchain-install-master: 1.10.0 -> 1.12.0
Date: Sun, 19 Apr 2026 20:39:04 +0000
Message-ID: <511548.patch.a91813148989@nixpkgs.nixlore.dev>
In-Reply-To: <511548@nixpkgs.nixlore.dev>
References: <511548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511548/commits/a91813148989982e8e441a95e873cc17f28d8de8
X-GitHub-Login: quiode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-dynamically-patchelf-binaries.patch  | 101 +++++++++---------
 .../default.nix                               |   8 +-
 2 files changed, 57 insertions(+), 52 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
index 1754ce11c4d3..30479e2e2b1b 100644
--- a/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
@@ -1,61 +1,66 @@
 diff --git a/src/main.rs b/src/main.rs
-index 3cb6896..7f070e0 100644
+index d8b46b5..55b8cba 100644
 --- a/src/main.rs
 +++ b/src/main.rs
-@@ -275,7 +275,9 @@ fn install_single_toolchain(
-
-     // install
-     if maybe_dry_client.is_some() {
--        rename(&toolchain.dest, toolchain_path)?;
-+        rename(&toolchain.dest, toolchain_path.clone())?;
-+        nix_patchelf(toolchain_path)
-+            .expect("failed to patch toolchain for NixOS");
-         eprintln!(
-             "toolchain `{}` is successfully installed!",
-             toolchain.dest.display()
-@@ -291,6 +293,45 @@ fn install_single_toolchain(
-     Ok(())
+@@ -360,7 +360,9 @@ impl<'a> Installer<'a> {
+ 
+         // install
+         if self.actually_install {
+-            rename(&toolchain.dest, toolchain_path)?;
++            rename(&toolchain.dest, toolchain_path.clone())?;
++            nix_patchelf(toolchain_path, toolchain.host_target)
++                .expect("failed to patch toolchain for NixOS");
+             eprintln!(
+                 "toolchain `{}` is successfully installed!",
+                 toolchain.dest.display()
+@@ -377,6 +379,50 @@ impl<'a> Installer<'a> {
+     }
  }
-
-+fn nix_patchelf(mut toolchain_path: PathBuf) -> Result<(), Error> {
-+    toolchain_path.push("bin");
+ 
++fn nix_patchelf(toolchain_path: PathBuf, host_target: &str) -> Result<(), Error> {
++    for toolchain_path in [
++        &toolchain_path.join("bin"),
++        &toolchain_path.join("lib"),
++        &toolchain_path
++            .join("lib")
++            .join("rustlib")
++            .join(host_target)
++            .join("bin"),
++        &toolchain_path
++            .join("lib")
++            .join("rustlib")
++            .join(host_target)
++            .join("bin")
++            .join("gcc-ld"),
++        &toolchain_path
++            .join("lib")
++            .join("rustlib")
++            .join(host_target)
++            .join("lib"),
++    ] {
++        for entry in toolchain_path.read_dir()? {
++            let entry = entry?;
++            eprintln!(
++                "info: you seem to be running NixOS. Attempting to patch {}",
++                entry.path().to_str().unwrap()
++            );
 +
-+    for entry in toolchain_path.read_dir()? {
-+        let entry = entry?;
-+        if !entry.file_type()?.is_file() {
-+            continue;
++            let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
++                .arg("--set-interpreter")
++                .arg("@dynamicLinker@")
++                .arg(entry.path())
++                .output();
++            let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
++                .arg("--set-rpath")
++                .arg("@libPath@")
++                .arg(entry.path())
++                .output();
 +        }
-+
-+        eprintln!("info: you seem to be running NixOS. Attempting to patch {}",
-+                  entry.path().to_str().unwrap());
-+        let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
-+            .arg("--set-interpreter")
-+            .arg("@dynamicLinker@")
-+            .arg(entry.path())
-+            .output();
-+    }
-+
-+    toolchain_path.pop();
-+    toolchain_path.push("lib");
-+
-+    for entry in toolchain_path.read_dir()? {
-+        let entry = entry?;
-+        if !entry.file_type()?.is_file() {
-+            continue;
-+        }
-+
-+        eprintln!("info: you seem to be running NixOS. Attempting to patch {}",
-+                  entry.path().to_str().unwrap());
-+        let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
-+            .arg("--set-rpath")
-+            .arg("@libPath@")
-+            .arg(entry.path())
-+            .output();
 +    }
 +
 +    Ok(())
 +}
 +
  fn fetch_master_commit(client: &Client, github_token: Option<&str>) -> Result<String, Error> {
-     eprintln!("fetching master commit hash... ");
+     eprintln!("fetching HEAD commit hash... ");
      fetch_master_commit_via_git()
diff --git a/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix b/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
index d5dddf1988ec..2caedb2d95cb 100644
--- a/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
+++ b/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustup-toolchain-install-master";
-  version = "1.10.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "kennytm";
     repo = "rustup-toolchain-install-master";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F2lMUNl+ZQTTaSpzzeIl6ijXou7J6tbPz6eQY9703qU=";
+    hash = "sha256-rcA+kZ53FdrImgQe9vIuSPXyU2i+akyYny+/kgRG6Zk=";
   };
 
-  cargoHash = "sha256-yEIkiOn8FTyfoTBFdbdJAfolgai8VFnnwSl/a8vDqbY=";
+  cargoHash = "sha256-rK+SSZ/EoaQflxkzhnxAab/AnJvpnEYb5RbwcR4VUow=";
 
   patches = lib.optional stdenv.hostPlatform.isLinux (
     replaceVars ./0001-dynamically-patchelf-binaries.patch {
@@ -46,6 +46,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "rustup-toolchain-install-master";
     homepage = "https://github.com/kennytm/rustup-toolchain-install-master";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ quio ];
   };
 })
