From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 0.204.5 -> 0.207.4
Date: Sun, 12 Oct 2025 09:19:37 +0000
Message-ID: <451281.patch.1f721eeaf4e7@nixpkgs.nixlore.dev>
In-Reply-To: <451281@nixpkgs.nixlore.dev>
References: <451281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451281/commits/1f721eeaf4e7903eecbd402e9e1a68799e2b10ed
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/zed-industries/zed/releases/tag/v0.207.4
- https://github.com/zed-industries/zed/releases/tag/v0.207.3
- https://github.com/zed-industries/zed/releases/tag/v0.206.7
- https://github.com/zed-industries/zed/releases/tag/v0.206.6
- https://github.com/zed-industries/zed/releases/tag/v0.205.9
- https://github.com/zed-industries/zed/releases/tag/v0.205.8
- https://github.com/zed-industries/zed/releases/tag/v0.205.6
- https://github.com/zed-industries/zed/releases/tag/v0.205.5
- https://github.com/zed-industries/zed/releases/tag/v0.205.4

Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
---
 .../0001-fix-duplicate-reqwest.patch          | 48 +++++++++++++++++
 .../ze/zed-editor/0001-linux-linker.patch     | 19 -------
 .../0002-fix-duplicate-reqwest.patch          | 48 -----------------
 pkgs/by-name/ze/zed-editor/package.nix        | 52 +++++++++----------
 4 files changed, 73 insertions(+), 94 deletions(-)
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
index 29dc13b403bc..0811b18ce66d 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.204.5";
+  version = "0.207.4";
 
   outputs = [
     "out"
@@ -112,38 +112,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P3mD4jaoQA4zWHjWtrvRBG25lgmudbkuFLP+Cy6xaDg=";
+    hash = "sha256-IKACHMKHIyq8UuqWlA6U/cdCi+wrevZwl2CINSWmmRc=";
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
 
-  postPatch =
+  postPatch = ''
     # Dynamically link WebRTC instead of static
-    ''
-      substituteInPlace $cargoDepsCopy/webrtc-sys-*/build.rs \
-        --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
-
-      # Zed team renamed the function but forgot to update its usage in this file
-      # We rename it ourselves for now, until upstream fixes the issue
-      substituteInPlace $cargoDepsCopy/reqwest-0.12*/src/blocking/client.rs \
-        --replace-fail "inner.redirect(policy)" "inner.redirect_policy(policy)"
-
-      # The generate-licenses script wants a specific version of cargo-about eventhough
-      # newer versions work just as well.
-      substituteInPlace script/generate-licenses \
-        --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
-    '';
-
-  cargoHash = "sha256-Mlcpcp9/+ZoUdQUYpYX33uxNoAE4gAFh0twGFxi4tNw=";
+    substituteInPlace $cargoDepsCopy/webrtc-sys-*/build.rs \
+      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
+
+    # Zed team renamed the function but forgot to update its usage in this file
+    # We rename it ourselves for now, until upstream fixes the issue
+    substituteInPlace $cargoDepsCopy/reqwest-0.12*/src/blocking/client.rs \
+      --replace-fail "inner.redirect(policy)" "inner.redirect_policy(policy)"
+
+    # The generate-licenses script wants a specific version of cargo-about eventhough
+    # newer versions work just as well.
+    substituteInPlace script/generate-licenses \
+      --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
+  '';
+
+  # remove package that has a broken Cargo.toml
+  # see: https://github.com/NixOS/nixpkgs/pull/445924#issuecomment-3334648753
+  depsExtraArgs.postBuild = ''
+    rm -r $out/git/*/candle-book/
+  '';
+
+  cargoHash = "sha256-jv8ytsttXFG5VlFWI885zLJsZn8rFkiFdPhUvNKOwpY=";
 
   nativeBuildInputs = [
     cmake
