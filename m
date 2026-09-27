From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-bundle: 0.9.0 -> 0.12.0
Date: Sun, 27 Sep 2026 17:03:08 +0000
Message-ID: <567563.patch.f497d94574fb@nixpkgs.nixlore.dev>
In-Reply-To: <567563@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563/commits/f497d94574fb6ffefad4a5ce73ff54f298595f74
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/burtonageo/cargo-bundle/compare/v0.9.0...v0.12.0
---
 pkgs/by-name/ca/cargo-bundle/package.nix     | 50 +++++++++++---------
 pkgs/by-name/ca/cargo-bundle/tests-env.patch | 26 ++++++++++
 2 files changed, 54 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-bundle/tests-env.patch

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index 8da4593b1dd3..3f956cdb719e 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -1,50 +1,48 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitHub,
+  fetchCrate,
   pkg-config,
   stdenv,
   libxkbcommon,
   wayland,
   openssl,
-  squashfs-tools,
-  makeBinaryWrapper,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bundle";
-  version = "0.9.0";
+  version = "0.12.0";
 
-  src = fetchFromGitHub {
-    owner = "burtonageo";
-    repo = "cargo-bundle";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8Ulah5NtjQh5dIB/nhTrDstnaub4LS9iH33E1iv1JpY=";
+  __structuredAttrs = true;
+
+  # git source doesn't ship a cargo.lock
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9H4FtNjyXGr7Dkw7hepy2Du9u83CjLTPMflGXUI8GG0=";
   };
 
-  cargoHash = "sha256-qE0ZDq0UJHfsivvI1W44u/pVjKMDGrghSl7sfau/pIY=";
+  cargoHash = "sha256-w35I7+GxlquxbqR5xl+5kn1sSzi2U38dgCy/X6CTFUY=";
+
+  # let the integration tests pick up the prebuilt release binary instead of
+  # assuming a cargo debug-build layout (target/debug/cargo-bundle)
+  patches = [ ./tests-env.patch ];
 
-  nativeBuildInputs = [
+  # native-tls links openssl on Linux, found via pkg-config; on darwin it
+  # uses the Security/system-libs framework instead
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    makeBinaryWrapper
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+
+    # linked by the winit dev-dependency when tests build
     libxkbcommon
     wayland
-    openssl
   ];
 
-  # squashfs tools are needed to build appimages for Linux
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/cargo-bundle \
-      --prefix PATH : ${lib.makeBinPath [ squashfs-tools ]}
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
@@ -53,12 +51,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Wrap rust executables in OS-specific app bundles";
-    mainProgram = "cargo-bundle";
+    longDescription = ''
+      cargo-bundle is a tool used to generate installers or app bundles for
+      executables built with cargo. It can create .app and .dmg bundles for
+      macOS, .deb packages and AppImage bundles for Linux, and .msi
+      installers for Windows (iOS and Windows support is experimental).
+    '';
     homepage = "https://github.com/burtonageo/cargo-bundle";
+    changelog = "https://github.com/burtonageo/cargo-bundle/tags";
     license = with lib.licenses; [
       asl20
       mit
     ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
+    mainProgram = "cargo-bundle";
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ca/cargo-bundle/tests-env.patch b/pkgs/by-name/ca/cargo-bundle/tests-env.patch
new file mode 100644
index 000000000000..150e6f44cb60
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-bundle/tests-env.patch
@@ -0,0 +1,26 @@
+diff --git a/tests/common.rs b/tests/common.rs
+index d40bd6db67e7..b0b5c05c0698 100644
+--- a/tests/common.rs
++++ b/tests/common.rs
+@@ -6,7 +6,20 @@ pub fn project_root() -> PathBuf {
+ }
+ 
+ pub fn cargo_bundle_bin() -> PathBuf {
+-    project_root().join("target/debug/cargo-bundle")
++    let debug_bin = project_root().join("target/debug/cargo-bundle");
++    if debug_bin.exists() {
++        return debug_bin;
++    }
++    // Fall back to a release build, possibly nested under a target triple
++    // directory (e.g. when the project is built by nix with `--target`).
++    let Ok(entries) = fs::read_dir(project_root().join("target")) else {
++        return debug_bin;
++    };
++    entries
++        .flatten()
++        .map(|entry| entry.path().join("release/cargo-bundle"))
++        .find(|candidate| candidate.exists())
++        .unwrap_or(debug_bin)
+ }
+ 
+ #[cfg(test)]
