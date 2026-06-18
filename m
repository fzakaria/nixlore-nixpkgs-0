From: "Kai Berszin" <git@kai.run>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bender: 0.31.0 -> 0.32.0
Date: Thu, 18 Jun 2026 10:07:48 +0000
Message-ID: <532944.patch.15f85c338ebb@nixpkgs.nixlore.dev>
In-Reply-To: <532944@nixpkgs.nixlore.dev>
References: <532944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532944/commits/15f85c338ebb1c17920de5f7406a3b006bf79f49
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-4-6)
---
 pkgs/by-name/be/bender/build-rs.patch | 24 +++++++++++
 pkgs/by-name/be/bender/package.nix    | 59 +++++++++++++++++++++++++--
 2 files changed, 80 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/be/bender/build-rs.patch

diff --git a/pkgs/by-name/be/bender/build-rs.patch b/pkgs/by-name/be/bender/build-rs.patch
new file mode 100644
index 000000000000..5070150cb1ae
--- /dev/null
+++ b/pkgs/by-name/be/bender/build-rs.patch
@@ -0,0 +1,24 @@
+--- a/crates/bender-slang/build.rs
++++ b/crates/bender-slang/build.rs
+@@ -55,6 +55,9 @@
+         .define("CMAKE_DISABLE_FIND_PACKAGE_fmt", "ON")
+         .define("CMAKE_DISABLE_FIND_PACKAGE_mimalloc", "ON")
+         .define("CMAKE_DISABLE_FIND_PACKAGE_Boost", "ON")
++        .define("FETCHCONTENT_SOURCE_DIR_SLANG", "@slangSrc@")
++        .define("FETCHCONTENT_SOURCE_DIR_FMT", "@fmtSrc@")
++        .define("FETCHCONTENT_SOURCE_DIR_MIMALLOC", "@mimallocSrc@")
+         .profile(cmake_profile);
+
+     // Apply common defines and flags
+@@ -71,9 +74,9 @@
+     // With FetchContent, cmake builds slang in a _deps subdirectory rather than
+     // installing it. Point directly at the FetchContent build/source directories.
+     let slang_lib_dir = dst.join("build/_deps/slang-build/lib");
+-    let slang_include_dir = dst.join("build/_deps/slang-src/include");
++    let slang_include_dir = std::path::PathBuf::from("@slangSrc@").join("include");
+     let slang_generated_include_dir = dst.join("build/_deps/slang-build/source");
+-    let fmt_include_dir = dst.join("build/_deps/fmt-src/include");
++    let fmt_include_dir = std::path::PathBuf::from("@fmtSrc@").join("include");
+
+     // Generate cpp/compile_flags.txt for clangd IDE support
+     if !in_publish {
diff --git a/pkgs/by-name/be/bender/package.nix b/pkgs/by-name/be/bender/package.nix
index d24cf42cfeeb..83671a8dceeb 100644
--- a/pkgs/by-name/be/bender/package.nix
+++ b/pkgs/by-name/be/bender/package.nix
@@ -3,23 +3,69 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  replaceVars,
   gitMinimal,
+  cmake,
+  installShellFiles,
+  python3,
 }:
 let
   target = stdenv.hostPlatform.rust.cargoShortTarget;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bender";
-  version = "0.31.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "pulp-platform";
     repo = "bender";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-91VS3cXscq2Lu2oP3b5WJ1sp7HhMhw+BgOVTFsC6pnc=";
+    hash = "sha256-Pyx68NTlCNTGKXdEGG9YML5E+vJlLHlPQjjbSV2uOsE=";
   };
 
-  cargoHash = "sha256-lgEg9Sf5n3zbm/vbn+vLBGmqBOA1aTcCBCFYrzwPVCk=";
+  cargoHash = "sha256-XItTYqTTN8KBvyFmDSKIgVURox/1tmAFjDAM8Vq3zxo=";
+
+  patches = [
+    (replaceVars ./build-rs.patch {
+      # We will download them instead of cmake's fetchContent
+      #
+      # We manually build the dependencies as
+      # bender-slang builds slang as a private cmake dependency with specific
+      # compile-time defines (SLANG_USE_MIMALLOC, SLANG_BOOST_SINGLE_HEADER, etc.)
+      # that must match between the library and the cxx bridge to avoid ABI
+      # incompatibilities.
+      slangSrc = fetchFromGitHub {
+        owner = "MikePopoloski";
+        repo = "slang";
+        tag = "v11.0";
+        hash = "sha256-popHzwX0qwv2POAl7/qX3e//OwJRXGtSl9xogpSn2LI=";
+      };
+
+      fmtSrc = fetchFromGitHub {
+        owner = "fmtlib";
+        repo = "fmt";
+        tag = "12.1.0";
+        hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
+      };
+
+      mimallocSrc = fetchFromGitHub {
+        owner = "microsoft";
+        repo = "mimalloc";
+        tag = "v3.3.2";
+        hash = "sha256-GZ37qQVDe9jgMb4Coe5oKvgaLTspZDlSkS5rdy1MfUU=";
+      };
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+    python3
+  ];
+
+  # owo-colors wraps test assertions in ANSI codes when TERM is set,
+  # causing string-matching tests to fail in the sandbox.
+  preCheck = "export NO_COLOR=1";
 
   nativeCheckInputs = [ gitMinimal ];
   postCheck = ''
@@ -27,6 +73,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     BENDER="$PWD/target/${target}/$cargoBuildType/bender" tests/run_all.sh
   '';
 
+  postInstall = ''
+    installShellCompletion --cmd bender \
+      --bash <($out/bin/bender completion bash) \
+      --fish <($out/bin/bender completion fish) \
+      --zsh <($out/bin/bender completion zsh)
+  '';
+
   meta = {
     description = "Dependency management tool for hardware projects";
     homepage = "https://github.com/pulp-platform/bender";
