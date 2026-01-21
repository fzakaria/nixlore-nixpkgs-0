From: "Nikita Krasnov" <nikita.nikita.krasnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-c: add setupHook
Date: Wed, 21 Jan 2026 13:38:43 +0000
Message-ID: <482280.patch.f796265cca56@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280/commits/f796265cca56650149873effe8873342205f04a7
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-c/package.nix   |  11 ++
 pkgs/by-name/ca/cargo-c/setup-hook.sh | 155 ++++++++++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-c/setup-hook.sh

diff --git a/pkgs/by-name/ca/cargo-c/package.nix b/pkgs/by-name/ca/cargo-c/package.nix
index 557b21f65d0e..1d1f3746674b 100644
--- a/pkgs/by-name/ca/cargo-c/package.nix
+++ b/pkgs/by-name/ca/cargo-c/package.nix
@@ -8,11 +8,20 @@
   stdenv,
   libiconv,
   rav1e,
+  makeSetupHook,
+  buildPackages,
 }:
 
 let
   # this version may need to be updated along with package version
   cargoVersion = "0.90.0";
+  sh = makeSetupHook {
+    name = "setup-hook";
+    substitutions = {
+      inherit (stdenv.targetPlatform.rust) rustcTargetSpec;
+      inherit (buildPackages.rust.envVars) setEnv;
+    };
+  } ./setup-hook.sh;
 in
 rustPlatform.buildRustPackage rec {
   pname = "cargo-c";
@@ -48,6 +57,8 @@ rustPlatform.buildRustPackage rec {
     runHook postInstallCheck
   '';
 
+  setupHook = "${sh}/nix-support/setup-hook";
+
   passthru = {
     tests = {
       inherit rav1e;
diff --git a/pkgs/by-name/ca/cargo-c/setup-hook.sh b/pkgs/by-name/ca/cargo-c/setup-hook.sh
new file mode 100644
index 000000000000..2133787f955f
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-c/setup-hook.sh
@@ -0,0 +1,155 @@
+# shellcheck shell=bash disable=SC2154
+
+cargocBuildHook() {
+    echo "Executing cargocBuildHook"
+
+    # Let stdenv handle stripping, for consistency and to not break
+    # separateDebugInfo.
+    export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false
+
+    if [ -n "${buildAndTestSubdir-}" ]; then
+        # ensure the output doesn't end up in the subdirectory
+        CARGO_TARGET_DIR="$(pwd)/target"
+        export CARGO_TARGET_DIR
+
+        pushd "${buildAndTestSubdir}" || exit
+    fi
+
+    local flagsArray=()
+
+    flagsArray+=(
+        "-j$NIX_BUILD_CORES"
+        "--target=@rustcTargetSpec@"
+        "--frozen"
+    )
+
+    if [ "${cargoBuildType}" != "debug" ]; then
+        flagsArray+=("--profile" "${cargoBuildType}")
+    fi
+
+    if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
+        flagsArray+=("--no-default-features")
+    fi
+
+    if [ -n "${cargoBuildFeatures-}" ]; then
+        flagsArray+=("--features=$(concatStringsSep "," cargoBuildFeatures)")
+    fi
+
+    concatTo flagsArray cargoCFlags
+
+    echoCmd 'cargocBuildHook flags' "${flagsArray[@]}"
+
+    @setEnv@ cargo cbuild "${flagsArray[@]}"
+
+    echo "Finished cargocBuildHook"
+}
+
+cargocCheckHook() {
+    echo "Executing cargocCheckHook"
+
+    # Let stdenv handle stripping, for consistency and to not break
+    # separateDebugInfo.
+    export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false
+
+    if [ -n "${buildAndTestSubdir-}" ]; then
+        # ensure the output doesn't end up in the subdirectory
+        CARGO_TARGET_DIR="$(pwd)/target"
+        export CARGO_TARGET_DIR
+
+        pushd "${buildAndTestSubdir}" || exit
+    fi
+
+    local flagsArray=()
+
+    flagsArray+=(
+        "-j$NIX_BUILD_CORES"
+        "--target=@rustcTargetSpec@"
+        "--frozen"
+    )
+
+    if [ "${cargoBuildType}" != "debug" ]; then
+        flagsArray+=("--profile" "${cargoBuildType}")
+    fi
+
+    if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
+        flagsArray+=("--no-default-features")
+    fi
+
+    if [ -n "${cargoBuildFeatures-}" ]; then
+        flagsArray+=("--features=$(concatStringsSep "," cargoBuildFeatures)")
+    fi
+
+    concatTo flagsArray cargoCFlags
+
+    echoCmd 'cargocCheckHook flags' "${flagsArray[@]}"
+
+    @setEnv@ cargo ctest "${flagsArray[@]}"
+
+    echo "Finished cargocCheckHook"
+}
+
+cargocInstallHook() {
+    echo "Executing cargocInstallHook"
+
+    # Let stdenv handle stripping, for consistency and to not break
+    # separateDebugInfo.
+    export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false
+
+    if [ -n "${buildAndTestSubdir-}" ]; then
+        # ensure the output doesn't end up in the subdirectory
+        CARGO_TARGET_DIR="$(pwd)/target"
+        export CARGO_TARGET_DIR
+
+        pushd "${buildAndTestSubdir}" || exit
+    fi
+
+    local flagsArray=()
+
+    if [ -z "${dontAddPrefix-}" ]; then
+        flagsArray+=("--prefix=$prefix")
+    fi
+
+    flagsArray+=(
+        "-j$NIX_BUILD_CORES"
+        "--target=@rustcTargetSpec@"
+        "--frozen"
+        "--libdir=${!outputLib}/lib"
+        "--includedir=${!outputInclude}/include"
+        "--bindir=${!outputBin}/bin"
+        "--pkgconfigdir=${!outputDev}/lib/pkgconfig"
+        "--datarootdir=${!outputBin}/share"
+        "--datadir=${!outputBin}/share"
+    )
+
+    if [ "${cargoBuildType}" != "debug" ]; then
+        flagsArray+=("--profile" "${cargoBuildType}")
+    fi
+
+    if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
+        flagsArray+=("--no-default-features")
+    fi
+
+    if [ -n "${cargoBuildFeatures-}" ]; then
+        flagsArray+=("--features=$(concatStringsSep "," cargoBuildFeatures)")
+    fi
+
+    concatTo flagsArray cargoCFlags
+
+    echoCmd 'cargocInstallHook flags' "${flagsArray[@]}"
+
+    @setEnv@ cargo cinstall "${flagsArray[@]}"
+
+    echo "Finished cargocInstallHook"
+}
+
+if [ -z "${dontUseCargocBuild-}" ]; then
+    postBuildHooks+=(cargocBuildHook)
+fi
+
+if [ -z "${dontUseCargocCheck-}" ]; then
+    postCheckHooks+=(cargocCheckHook)
+fi
+
+if [ -z "${dontUseCargocInstall-}" ]; then
+    postInstallHooks+=(cargocInstallHook)
+fi
