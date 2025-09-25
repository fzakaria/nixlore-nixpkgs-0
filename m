From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] zed-editor: fix build
Date: Thu, 25 Sep 2025 01:47:40 +0000
Message-ID: <445924.patch.23c2034971c5@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/23c2034971c5640ace22bb7aca4bd7923a59c8a1
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-duplicate-reqwest.patch          | 48 +++++++++++++++++++
 .../ze/zed-editor/0001-linux-linker.patch     | 19 --------
 .../0002-fix-duplicate-reqwest.patch          | 48 -------------------
 pkgs/by-name/ze/zed-editor/package.nix        | 19 ++++----
 4 files changed, 58 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch
 delete mode 100644 pkgs/by-name/ze/zed-editor/0001-linux-linker.patch
 delete mode 100644 pkgs/by-name/ze/zed-editor/0002-fix-duplicate-reqwest.patch

diff --git a/pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch b/pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch
new file mode 100644
index 000000000000..27b49e8ddf1b
--- /dev/null
+++ b/pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch
@@ -0,0 +1,48 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 22427fb..75a924a 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -12162,43 +12162,6 @@ dependencies = [
+  "winreg 0.50.0",
+ ]
+
+-[[package]]
+-name = "reqwest"
+-version = "0.12.15"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d19c46a6fdd48bc4dab94b6103fccc55d34c67cc0ad04653aad4ea2a07cd7bbb"
+-dependencies = [
+- "base64 0.22.1",
+- "bytes 1.10.1",
+- "futures-channel",
+- "futures-core",
+- "futures-util",
+- "http 1.3.1",
+- "http-body 1.0.1",
+- "http-body-util",
+- "hyper 1.6.0",
+- "hyper-util",
+- "ipnet",
+- "js-sys",
+- "log",
+- "mime",
+- "once_cell",
+- "percent-encoding",
+- "pin-project-lite",
+- "serde",
+- "serde_json",
+- "serde_urlencoded",
+- "sync_wrapper 1.0.2",
+- "tokio",
+- "tower 0.5.2",
+- "tower-service",
+- "url",
+- "wasm-bindgen",
+- "wasm-bindgen-futures",
+- "web-sys",
+- "windows-registry 0.4.0",
+-]
+-
+ [[package]]
+ name = "reqwest"
+ version = "0.12.15"
diff --git a/pkgs/by-name/ze/zed-editor/0001-linux-linker.patch b/pkgs/by-name/ze/zed-editor/0001-linux-linker.patch
deleted file mode 100644
index 5deef7339a72..000000000000
--- a/pkgs/by-name/ze/zed-editor/0001-linux-linker.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/.cargo/config.toml b/.cargo/config.toml
-index 717c5e1..0bb7b6c 100644
---- a/.cargo/config.toml
-+++ b/.cargo/config.toml
-@@ -5,14 +5,6 @@ rustflags = ["-C", "symbol-mangling-version=v0", "--cfg", "tokio_unstable"]
- [alias]
- xtask = "run --package xtask --"
- 
--[target.x86_64-unknown-linux-gnu]
--linker = "clang"
--rustflags = ["-C", "link-arg=-fuse-ld=mold"]
--
--[target.aarch64-unknown-linux-gnu]
--linker = "clang"
--rustflags = ["-C", "link-arg=-fuse-ld=mold"]
--
- [target.'cfg(target_os = "windows")']
- rustflags = [
-     "--cfg",
diff --git a/pkgs/by-name/ze/zed-editor/0002-fix-duplicate-reqwest.patch b/pkgs/by-name/ze/zed-editor/0002-fix-duplicate-reqwest.patch
deleted file mode 100644
index 27b49e8ddf1b..000000000000
--- a/pkgs/by-name/ze/zed-editor/0002-fix-duplicate-reqwest.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 22427fb..75a924a 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -12162,43 +12162,6 @@ dependencies = [
-  "winreg 0.50.0",
- ]
-
--[[package]]
--name = "reqwest"
--version = "0.12.15"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "d19c46a6fdd48bc4dab94b6103fccc55d34c67cc0ad04653aad4ea2a07cd7bbb"
--dependencies = [
-- "base64 0.22.1",
-- "bytes 1.10.1",
-- "futures-channel",
-- "futures-core",
-- "futures-util",
-- "http 1.3.1",
-- "http-body 1.0.1",
-- "http-body-util",
-- "hyper 1.6.0",
-- "hyper-util",
-- "ipnet",
-- "js-sys",
-- "log",
-- "mime",
-- "once_cell",
-- "percent-encoding",
-- "pin-project-lite",
-- "serde",
-- "serde_json",
-- "serde_urlencoded",
-- "sync_wrapper 1.0.2",
-- "tokio",
-- "tower 0.5.2",
-- "tower-service",
-- "url",
-- "wasm-bindgen",
-- "wasm-bindgen-futures",
-- "web-sys",
-- "windows-registry 0.4.0",
--]
--
- [[package]]
- name = "reqwest"
- version = "0.12.15"
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 98108780d228..fdef99ae356e 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -115,15 +115,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-IKACHMKHIyq8UuqWlA6U/cdCi+wrevZwl2CINSWmmRc=";
   };
 
-  patches = [
-    # Upstream delegates linking on Linux to clang to make use of mold,
-    # but builds fine with our standard linker.
-    # This patch removes their linker override from the cargo config.
-    ./0001-linux-linker.patch
-  ];
-
   cargoPatches = [
-    ./0002-fix-duplicate-reqwest.patch
+    ./0001-fix-duplicate-reqwest.patch
   ];
 
   postPatch =
@@ -143,7 +136,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-z1mp4r/Is4jWMeEO3qwdDGVDVQ9wAsIJIg3FaMzaCfQ=";
+  depsExtraArgs = {
+    # remove package that has a broken Cargo.toml
+    # see: https://github.com/NixOS/nixpkgs/pull/445924#issuecomment-3334648753
+    postBuild = ''
+      rm -r $out/git/*/candle-book/
+    '';
+  };
+
+  cargoHash = "sha256-jv8ytsttXFG5VlFWI885zLJsZn8rFkiFdPhUvNKOwpY=";
 
   nativeBuildInputs = [
     cmake
