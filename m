From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa-libclc: init at 22.1.8.3, use in mesa
Date: Thu, 06 Aug 2026 06:02:32 +0000
Message-ID: <549754.patch.3279ccd8515c@nixpkgs.nixlore.dev>
In-Reply-To: <549754@nixpkgs.nixlore.dev>
References: <549754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549754/commits/3279ccd8515c27c1437bc765558323abce6b69d3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesa-libclc/package.nix     | 58 +++++++++++++++++++++
 pkgs/development/libraries/mesa/darwin.nix  |  3 +-
 pkgs/development/libraries/mesa/default.nix |  3 +-
 3 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/me/mesa-libclc/package.nix

diff --git a/pkgs/by-name/me/mesa-libclc/package.nix b/pkgs/by-name/me/mesa-libclc/package.nix
new file mode 100644
index 000000000000..9bc61617264e
--- /dev/null
+++ b/pkgs/by-name/me/mesa-libclc/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  buildEnv,
+  cmake,
+  llvmPackages_22,
+  mesa,
+  spirv-llvm-translator,
+}:
+let
+  spirv-llvm-translator' = spirv-llvm-translator.override {
+    inherit (llvmPackages_22) llvm;
+  };
+  tools = buildEnv {
+    name = "mesa-libclc-tools";
+    paths = [
+      llvmPackages_22.clang-unwrapped
+      llvmPackages_22.llvm
+    ];
+    pathsToLink = [ "/bin" ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mesa-libclc";
+  version = "22.1.8.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "karolherbst";
+    repo = "mesa-libclc";
+    tag = finalAttrs.version;
+    hash = "sha256-YQkVgI5vfQsjf07z5bJ9FCm85TsX7SN2ODEitIB46zg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    spirv-llvm-translator'
+  ];
+
+  buildInputs = [
+    llvmPackages_22.llvm
+  ];
+
+  cmakeFlags = [
+    "-DLIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR=${tools}/bin"
+  ];
+
+  meta = {
+    description = "Mesa fork of libclc, for use with Rusticl";
+    homepage = "https://gitlab.freedesktop.org/karolherbst/mesa-libclc";
+    changelog = "https://gitlab.freedesktop.org/karolherbst/mesa-libclc/-/releases/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    inherit (mesa.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index fb64f9e70d60..c0376c69cb2b 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -20,6 +20,7 @@
   libx11,
   libxcb,
   libxshmfence,
+  mesa-libclc,
   spirv-llvm-translator,
   spirv-tools,
   zlib,
@@ -85,8 +86,8 @@ stdenv.mkDerivation {
     libpng
     libxml2 # should be propagated from libllvm
     llvmPackages.libclang
-    llvmPackages.libclc
     llvmPackages.libllvm
+    mesa-libclc
     python3Packages.python # for shebang
     spirv-llvm-translator
     spirv-tools
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 8afb9543d51b..50094b9f3ca9 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -21,6 +21,7 @@
   libva-minimal,
   llvmPackages,
   lm_sensors,
+  mesa-libclc,
   meson,
   ninja,
   pkg-config,
@@ -280,9 +281,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxxf86vm
     llvmPackages.clang
     llvmPackages.clang-unwrapped
-    llvmPackages.libclc
     llvmPackages.libllvm
     lm_sensors
+    mesa-libclc
     python3Packages.python # for shebang
     spirv-llvm-translator
     udev
