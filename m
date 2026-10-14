From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lixPackageSets.lix_2_96.lix: init at 2.96.0"
Date: Wed, 14 Oct 2026 08:37:07 +0000
Message-ID: <573938.patch.222d3b00c7d5@nixpkgs.nixlore.dev>
In-Reply-To: <573938@nixpkgs.nixlore.dev>
References: <573938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573938/commits/222d3b00c7d5c85839d61538c12866d753fd2d69
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/2.96.nix    | 33 -----------
 .../package-management/lix/common-lix.nix     | 59 +------------------
 pkgs/tools/package-management/lix/default.nix | 10 ----
 .../lix/lix-rs-tests-whole-archive.patch      | 39 ------------
 4 files changed, 3 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/tools/package-management/lix/2.96.nix
 delete mode 100644 pkgs/tools/package-management/lix/lix-rs-tests-whole-archive.patch

diff --git a/pkgs/tools/package-management/lix/2.96.nix b/pkgs/tools/package-management/lix/2.96.nix
deleted file mode 100644
index 0e33d5dc8d60..000000000000
--- a/pkgs/tools/package-management/lix/2.96.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  fetchFromGitea,
-  nix-update-script,
-  rustPlatform,
-}:
-rec {
-  version = "2.96.0";
-
-  useMimalloc = true;
-  useLicxxbridge = true;
-
-  src = fetchFromGitea {
-    domain = "git.lix.systems";
-    owner = "lix-project";
-    repo = "lix";
-    rev = version;
-    hash = "sha256-KKYenrZApSilj02krgybcdIu3S37bMrn00POKKpFc2Q=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    name = "lix-${version}";
-    inherit src;
-    hash = "sha256-aLLl8Zp9txhAxlBj55lOo25NSz0z33pg1XDdEdCppy8=";
-  };
-
-  updateScript = nix-update-script {
-    attrPath = "lixPackageSets.lix_2_96.lix";
-    extraArgs = [
-      "--override-filename=pkgs/tools/package-management/lix/2.96.nix"
-      "--version-regex=^(2[.]96[.][0-9]+)$"
-    ];
-  };
-}
diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index eab5e82878b5..6f4d41a9928f 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -11,8 +11,6 @@
   patches ? [ ],
   knownVulnerabilities ? [ ],
   updateScript ? null,
-  useMimalloc ? false,
-  useLicxxbridge ? false,
 }@args:
 
 assert lib.assertMsg (
@@ -34,7 +32,6 @@ assert lib.assertMsg (
   brotli,
   busybox-sandbox-shell,
   bzip2,
-  cacert,
   callPackage,
   capnproto,
   cargo,
@@ -59,7 +56,6 @@ assert lib.assertMsg (
   lsof,
   mercurial,
   mdbook,
-  mdbook-linkcheck2,
   nlohmann_json,
   ninja,
   openssl,
@@ -73,7 +69,6 @@ assert lib.assertMsg (
   rapidcheck,
   sqlite,
   systemtap-sdt,
-  mimalloc,
   util-linuxMinimal,
   removeReferencesTo,
   xz,
@@ -120,10 +115,6 @@ let
   parseToYAML = lib.versionAtLeast version "2.93";
   usesCapnp = lib.versionAtLeast version "2.94";
 
-  cxxLinker = ccStdenv: lib.getExe' ccStdenv.cc "${ccStdenv.cc.targetPrefix}c++";
-  hostCargoEnvVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
-  buildCargoEnvVar = stdenv.buildPlatform.rust.cargoEnvVarTarget;
-
   mesonCrossFile =
     deps:
     runCommand "lix-cross-file.conf"
@@ -138,30 +129,6 @@ let
         printf "%s" "$input" > $out
         substituteInPlace $out --replace-fail @deps@ "$(cat ${deps})"
       '';
-
-  # Lix ≥ 2.96 builds the Rust<->C++ bridge once and let Meson reuse it instead
-  # of re-running `cargo build ` inside the build.
-  licxxbridge =
-    if useLicxxbridge then
-      buildPackages.rustPlatform.buildRustPackage {
-        pname = "licxxbridge";
-        version = "0-unstable-${version}";
-
-        inherit src cargoDeps;
-
-        cargoBuildFlags = [
-          "-p"
-          "licxxbridge"
-        ];
-        cargoTestFlags = [
-          "-p"
-          "licxxbridge"
-        ];
-
-        meta.mainProgram = "licxxbridge";
-      }
-    else
-      null;
 in
 # gcc miscompiles coroutines at least until 13.2, possibly longer
 # do not remove this check unless you are sure you (or your users) will not report bugs to Lix upstream about GCC miscompilations.
@@ -171,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lix";
 
   version = "${version}${suffix}";
+  env.VERSION_SUFFIX = suffix;
 
   inherit src patches;
 
@@ -242,9 +210,6 @@ stdenv.mkDerivation (finalAttrs: {
         p.tappy
         p.ruff
       ]
-      ++ lib.optionals (finalAttrs.doInstallCheck && lib.versionAtLeast version "2.96") [
-        p.mistletoe
-      ]
       ++ lib.optionals usesCapnp [ p.pycapnp ]
     ))
     pkg-config
@@ -274,10 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
     mdbook
     doxygen
   ]
-  ++ lib.optionals (enableDocumentation && lib.versionAtLeast version "2.96") [
-    mdbook-linkcheck2
-    cacert
-  ]
   ++ lib.optionals (hasDtraceSupport && withDtrace) [ systemtap-sdt ]
   ++ lib.optionals pastaFod [ passt ]
   ++ lib.optionals parseToYAML [ yq ]
@@ -286,8 +247,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ]
   ++ lib.optionals (withPlugins && finalAttrs.doInstallCheck) [
     curl
-  ]
-  ++ lib.optionals useLicxxbridge [ licxxbridge ];
+  ];
 
   buildInputs = [
     boost
@@ -315,14 +275,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isx86_64) [ libcpuid ]
   ++ lib.optionals withLibseccomp [ libseccomp ]
   ++ lib.optionals withAWS [ aws-sdk-cpp ]
-  ++ lib.optionals (hasDtraceSupport && withDtrace) [ libsystemtap ]
-  ++ lib.optionals useMimalloc [ mimalloc ];
+  ++ lib.optionals (hasDtraceSupport && withDtrace) [ libsystemtap ];
 
   inherit cargoDeps;
 
   env = {
-    VERSION_SUFFIX = suffix;
-
     # Meson allows referencing a /usr/share/cargo/registry shaped thing for subproject sources.
     # Turns out the Nix-generated Cargo dependencies are named the same as they
     # would be in a Cargo registry cache.
@@ -337,12 +294,6 @@ stdenv.mkDerivation (finalAttrs: {
     # ELF only: Apple's ld64 rejects `-z`, and Mach-O stacks are already
     # non-executable unless linked with `-allow_stack_execute`.
     NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isElf "-z,noexecstack";
-  }
-  // lib.optionalAttrs (lib.versionAtLeast version "2.96") {
-    "CARGO_TARGET_${hostCargoEnvVar}_LINKER" = cxxLinker stdenv;
-  }
-  // lib.optionalAttrs (lib.versionAtLeast version "2.96" && hostCargoEnvVar != buildCargoEnvVar) {
-    "CARGO_TARGET_${buildCargoEnvVar}_LINKER" = cxxLinker buildPackages.clangStdenv;
   };
 
   propagatedBuildInputs = [
@@ -393,7 +344,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "enable-tests" true)
     (lib.mesonBool "enable-docs" enableDocumentation)
     (lib.mesonEnable "internal-api-docs" enableDocumentation)
-    (lib.mesonEnable "mimalloc" useMimalloc)
     (lib.mesonBool "enable-embedded-sandbox-shell" (
       stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
     ))
@@ -454,9 +404,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--${
       if stdenv.hostPlatform != stdenv.buildPlatform then "cross" else "native"
     }-file=${mesonCrossFile finalAttrs.builtinDeps}"
-  ]
-  ++ lib.optionals useLicxxbridge [
-    "-Dlicxxbridge=${lib.getExe licxxbridge}"
   ];
 
   ninjaFlags = [ "-v" ];
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 39c86f7687e2..94dcc04c8a68 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -178,16 +178,6 @@ lib.makeExtensible (
   {
     inherit makeLixScope;
 
-    lix_2_96 = self.makeLixScope {
-      attrName = "lix_2_96";
-
-      lix-args = (import ./2.96.nix { inherit fetchFromGitea rustPlatform nix-update-script; }) // {
-        patches = [
-          ./lix-rs-tests-whole-archive.patch
-        ];
-      };
-    };
-
     lix_2_95 = self.makeLixScope {
       attrName = "lix_2_95";
 
diff --git a/pkgs/tools/package-management/lix/lix-rs-tests-whole-archive.patch b/pkgs/tools/package-management/lix/lix-rs-tests-whole-archive.patch
deleted file mode 100644
index 6f3c5d6ec411..000000000000
--- a/pkgs/tools/package-management/lix/lix-rs-tests-whole-archive.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 9aae1c284737fd9a4dd4887647a2c49250dc0153 Mon Sep 17 00:00:00 2001
-From: Raito Bezarius <raito@lix.systems>
-Date: Mon, 13 Oct 2026 00:00:00 +0000
-Subject: [PATCH] lix-rs: link the C++ static library correctly in tests
-
-The `lix-rs-tests` test seems to link `liblix_cpp_static.a` before the
-Rust rlibs that reference the zngur bridge it contains.
-
-If I understand well, GNU ld resolves static archives in a single pass.
-
-The bridge objects are therefore never pulled out, and the link fails
-with undefined references to `_zngur_*`.
-
-To fix this, we force the whole archive in, hence we have no ordering problem.
-
-Also, the archive (contrary to upstream packaging) is built with LTO
-(Nixpkgs passes `-Db_lto=true`), so the link driver also has to load the
-LTO plugin.
----
- lix/lix-rs/build.rs | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/lix/lix-rs/build.rs b/lix/lix-rs/build.rs
-index 77b1a2c..26874ff 100644
---- a/lix/lix-rs/build.rs
-+++ b/lix/lix-rs/build.rs
-@@ -18,7 +18,8 @@ fn main() {
-     println!("cargo::rerun-if-env-changed=CXX_LINK_DIR_FOR_TEST");
-     if let Ok(dir) = env::var("CXX_LINK_DIR_FOR_TEST") {
-         println!("cargo::rustc-link-search={}", dir);
--        println!("cargo::rustc-link-lib=static=lix_cpp_static");
-+        println!("cargo::rustc-link-lib=static:+whole-archive=lix_cpp_static");
-+        println!("cargo::rustc-link-arg=-flto");
-     }
- 
-     // pull link args for each dependency we'll need to fully link.
--- 
-2.51.0
-
