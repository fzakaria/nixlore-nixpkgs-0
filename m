From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 0.207.4 -> 0.208.4
Date: Thu, 16 Oct 2025 15:34:05 +0000
Message-ID: <452633.patch.8402dd94b648@nixpkgs.nixlore.dev>
In-Reply-To: <452633@nixpkgs.nixlore.dev>
References: <452633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452633/commits/8402dd94b648148a5318b16a5c1ed2ee21a7b62a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-duplicate-reqwest.patch          | 48 -------------------
 pkgs/by-name/ze/zed-editor/package.nix        | 16 ++-----
 2 files changed, 4 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch

diff --git a/pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch b/pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch
deleted file mode 100644
index 27b49e8ddf1b..000000000000
--- a/pkgs/by-name/ze/zed-editor/0001-fix-duplicate-reqwest.patch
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
index 1247ce354597..d661d29dfbbd 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -101,7 +101,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.207.4";
+  version = "0.208.4";
 
   outputs = [
     "out"
@@ -114,23 +114,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IKACHMKHIyq8UuqWlA6U/cdCi+wrevZwl2CINSWmmRc=";
+    hash = "sha256-t8HSmvTaMtpJH0y21zpqP8vkG1rhYn/uXVccNaj9dcc=";
   };
 
-  cargoPatches = [
-    ./0001-fix-duplicate-reqwest.patch
-  ];
-
   postPatch = ''
     # Dynamically link WebRTC instead of static
     substituteInPlace $cargoDepsCopy/webrtc-sys-*/build.rs \
       --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
 
-    # Zed team renamed the function but forgot to update its usage in this file
-    # We rename it ourselves for now, until upstream fixes the issue
-    substituteInPlace $cargoDepsCopy/reqwest-0.12*/src/blocking/client.rs \
-      --replace-fail "inner.redirect(policy)" "inner.redirect_policy(policy)"
-
     # The generate-licenses script wants a specific version of cargo-about eventhough
     # newer versions work just as well.
     substituteInPlace script/generate-licenses \
@@ -143,7 +134,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm -r $out/git/*/candle-book/
   '';
 
-  cargoHash = "sha256-jv8ytsttXFG5VlFWI885zLJsZn8rFkiFdPhUvNKOwpY=";
+  #cargoHash = "sha256-M7IXbCx+gCjL5uATItkkeC3KfFl2trDm4nAappiP8FE=";
+  cargoHash = "sha256-0Ezuyvj0xSKFJtHB1kgUvyojcMV1RISOtutmlvWIZVM=";
 
   nativeBuildInputs = [
     cmake
