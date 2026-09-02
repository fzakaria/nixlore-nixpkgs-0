From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup-toolchain-install-master: move to by-name
Date: Wed, 02 Sep 2026 03:38:15 +0000
Message-ID: <558987.patch.951c2d636955@nixpkgs.nixlore.dev>
In-Reply-To: <558987@nixpkgs.nixlore.dev>
References: <558987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558987/commits/951c2d636955e623d1c6f48fe89c4d4e3c513a80
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally preferred, and helps allow for merge bot
---
 .../0001-dynamically-patchelf-binaries.patch  | 66 +++++++++++++++++++
 .../package.nix                               | 51 ++++++++++++++
 .../0001-dynamically-patchelf-binaries.patch  | 66 -------------------
 .../default.nix                               | 51 --------------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 117 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/ru/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
 create mode 100644 pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
 delete mode 100644 pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
 delete mode 100644 pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix

diff --git a/pkgs/by-name/ru/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch b/pkgs/by-name/ru/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
new file mode 100644
index 000000000000..30479e2e2b1b
--- /dev/null
+++ b/pkgs/by-name/ru/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
@@ -0,0 +1,66 @@
+diff --git a/src/main.rs b/src/main.rs
+index d8b46b5..55b8cba 100644
+--- a/src/main.rs
++++ b/src/main.rs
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
+ }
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
++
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
++        }
++    }
++
++    Ok(())
++}
++
+ fn fetch_master_commit(client: &Client, github_token: Option<&str>) -> Result<String, Error> {
+     eprintln!("fetching HEAD commit hash... ");
+     fetch_master_commit_via_git()
diff --git a/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix b/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
new file mode 100644
index 000000000000..4b656fdd70f3
--- /dev/null
+++ b/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  patchelf,
+  zlib,
+  pkg-config,
+  openssl,
+  xz,
+  replaceVars,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustup-toolchain-install-master";
+  version = "1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "kennytm";
+    repo = "rustup-toolchain-install-master";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oLd0NsnxXA1hupSkQAwI/lFXTktbQP5XsfkFX68+jAU=";
+  };
+
+  cargoHash = "sha256-GLNBAhwi/veUS4W6nwcCOcefVbADv962U4OqyujrT5Y=";
+
+  patches = lib.optional stdenv.hostPlatform.isLinux (
+    replaceVars ./0001-dynamically-patchelf-binaries.patch {
+      inherit patchelf;
+      dynamicLinker = "${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2";
+      libPath = lib.makeLibraryPath [
+        zlib
+        (placeholder "out" + "/lib")
+      ];
+    }
+  );
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    xz
+  ];
+
+  meta = {
+    description = "Install a rustc master toolchain usable from rustup";
+    mainProgram = "rustup-toolchain-install-master";
+    homepage = "https://github.com/kennytm/rustup-toolchain-install-master";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ quio ];
+  };
+})
diff --git a/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
deleted file mode 100644
index 30479e2e2b1b..000000000000
--- a/pkgs/development/tools/rust/rustup-toolchain-install-master/0001-dynamically-patchelf-binaries.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-diff --git a/src/main.rs b/src/main.rs
-index d8b46b5..55b8cba 100644
---- a/src/main.rs
-+++ b/src/main.rs
-@@ -360,7 +360,9 @@ impl<'a> Installer<'a> {
- 
-         // install
-         if self.actually_install {
--            rename(&toolchain.dest, toolchain_path)?;
-+            rename(&toolchain.dest, toolchain_path.clone())?;
-+            nix_patchelf(toolchain_path, toolchain.host_target)
-+                .expect("failed to patch toolchain for NixOS");
-             eprintln!(
-                 "toolchain `{}` is successfully installed!",
-                 toolchain.dest.display()
-@@ -377,6 +379,50 @@ impl<'a> Installer<'a> {
-     }
- }
- 
-+fn nix_patchelf(toolchain_path: PathBuf, host_target: &str) -> Result<(), Error> {
-+    for toolchain_path in [
-+        &toolchain_path.join("bin"),
-+        &toolchain_path.join("lib"),
-+        &toolchain_path
-+            .join("lib")
-+            .join("rustlib")
-+            .join(host_target)
-+            .join("bin"),
-+        &toolchain_path
-+            .join("lib")
-+            .join("rustlib")
-+            .join(host_target)
-+            .join("bin")
-+            .join("gcc-ld"),
-+        &toolchain_path
-+            .join("lib")
-+            .join("rustlib")
-+            .join(host_target)
-+            .join("lib"),
-+    ] {
-+        for entry in toolchain_path.read_dir()? {
-+            let entry = entry?;
-+            eprintln!(
-+                "info: you seem to be running NixOS. Attempting to patch {}",
-+                entry.path().to_str().unwrap()
-+            );
-+
-+            let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
-+                .arg("--set-interpreter")
-+                .arg("@dynamicLinker@")
-+                .arg(entry.path())
-+                .output();
-+            let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
-+                .arg("--set-rpath")
-+                .arg("@libPath@")
-+                .arg(entry.path())
-+                .output();
-+        }
-+    }
-+
-+    Ok(())
-+}
-+
- fn fetch_master_commit(client: &Client, github_token: Option<&str>) -> Result<String, Error> {
-     eprintln!("fetching HEAD commit hash... ");
-     fetch_master_commit_via_git()
diff --git a/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix b/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
deleted file mode 100644
index 4b656fdd70f3..000000000000
--- a/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  stdenv,
-  patchelf,
-  zlib,
-  pkg-config,
-  openssl,
-  xz,
-  replaceVars,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rustup-toolchain-install-master";
-  version = "1.12.1";
-
-  src = fetchFromGitHub {
-    owner = "kennytm";
-    repo = "rustup-toolchain-install-master";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-oLd0NsnxXA1hupSkQAwI/lFXTktbQP5XsfkFX68+jAU=";
-  };
-
-  cargoHash = "sha256-GLNBAhwi/veUS4W6nwcCOcefVbADv962U4OqyujrT5Y=";
-
-  patches = lib.optional stdenv.hostPlatform.isLinux (
-    replaceVars ./0001-dynamically-patchelf-binaries.patch {
-      inherit patchelf;
-      dynamicLinker = "${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2";
-      libPath = lib.makeLibraryPath [
-        zlib
-        (placeholder "out" + "/lib")
-      ];
-    }
-  );
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    xz
-  ];
-
-  meta = {
-    description = "Install a rustc master toolchain usable from rustup";
-    mainProgram = "rustup-toolchain-install-master";
-    homepage = "https://github.com/kennytm/rustup-toolchain-install-master";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ quio ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b3c7c74cdff..70703ba73320 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4077,10 +4077,6 @@ with pkgs;
   rust-bindgen-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped.nix { };
   rust-bindgen = callPackage ../development/tools/rust/bindgen { };
   rustup = callPackage ../development/tools/rust/rustup { };
-  rustup-toolchain-install-master =
-    callPackage ../development/tools/rust/rustup-toolchain-install-master
-      {
-      };
   scala_2_12 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.12"; };
   scala_2_13 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.13"; };
   scala_3 = callPackage ../development/compilers/scala { };
