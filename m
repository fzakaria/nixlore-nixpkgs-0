From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.cargoDocHook: init
Date: Sun, 03 Aug 2025 13:40:24 +0000
Message-ID: <430642.patch.79f5764ce82f@nixpkgs.nixlore.dev>
In-Reply-To: <430642@nixpkgs.nixlore.dev>
References: <430642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430642/commits/79f5764ce82f38b91ae8b114a6121334094eacea
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/hooks/cargo-doc-hook.sh              | 53 +++++++++++++++++++
 pkgs/build-support/rust/hooks/default.nix     | 12 +++++
 .../build-support/rust/hooks/test/default.nix | 25 +++++++++
 .../compilers/rust/make-rust-platform.nix     |  1 +
 4 files changed, 91 insertions(+)
 create mode 100644 pkgs/build-support/rust/hooks/cargo-doc-hook.sh

diff --git a/pkgs/build-support/rust/hooks/cargo-doc-hook.sh b/pkgs/build-support/rust/hooks/cargo-doc-hook.sh
new file mode 100644
index 000000000000..c0c3844cfdf4
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-doc-hook.sh
@@ -0,0 +1,53 @@
+# shellcheck shell=bash disable=SC2154,SC2164
+
+cargoDocBuildHook() {
+  echo "Executing cargoDocBuildHook"
+
+  if [[ -v buildAndTestSubdir ]]; then
+    local targetDir
+    targetDir="$(pwd)/target"
+    pushd "$buildAndTestSubdir"
+  fi
+
+  @setEnv@ cargo doc \
+    -j "$NIX_BUILD_CORES" \
+    --target "@rustcTarget@" \
+    --profile "$cargoBuildType" \
+    --offline \
+    --no-deps \
+    ${targetDir+--target-dir "$targetDir"} \
+    ${cargoBuildNoDefaultFeatures+--no-default-features} \
+    ${cargoBuildFeatures+--features="$(concatStringsSep "," cargoBuildFeatures)"} \
+    "${cargoDocFlags[@]}"
+
+  if [[ -v buildAndTestSubdir ]]; then
+    popd
+  fi
+
+  echo "Finished cargoDocBuildHook"
+}
+
+cargoDocInstallHook() {
+  echo "Executing cargoDocInstallHook"
+
+  # If no explicit outputRustdoc is specified, try devdoc and then out.
+  if [[ ! -v outputRustdoc ]]; then
+    for var in devdoc out; do
+      if [[ -v "$var" ]]; then
+        local outputRustdoc="$var"
+        break
+      fi
+    done
+  fi
+
+  mkdir -p "${!outputRustdoc}/share"
+
+  # Not installing into /share/doc as multiple-outputs.sh hook would move it
+  # to doc output.
+  cp -R -p -d "target/@targetSubdirectory@/doc" "${!outputRustdoc}/share/rustdoc"
+
+  echo "Finished cargoDocInstallHook"
+}
+
+postBuildHooks+=(cargoDocBuildHook)
+postInstallHooks+=(cargoDocInstallHook)
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index b9ea694c7c03..7e43be4fcf4c 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -134,4 +134,16 @@
       inherit clang;
     };
   } ./rust-bindgen-hook.sh;
+
+  cargoDocHook = makeSetupHook {
+    name = "cargo-doc-hook.sh";
+    substitutions = {
+      inherit (stdenv.targetPlatform.rust) rustcTarget;
+      inherit (rust.envVars) setEnv;
+      targetSubdirectory = target;
+    };
+    passthru.tests = {
+      test = tests.rust-hooks.cargoDocHook;
+    };
+  } ./cargo-doc-hook.sh;
 }
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
index 505c3edd577a..21cc75524ae7 100644
--- a/pkgs/build-support/rust/hooks/test/default.nix
+++ b/pkgs/build-support/rust/hooks/test/default.nix
@@ -101,4 +101,29 @@
     cargoCheckType = "release";
     doCheck = true;
   };
+
+  cargoDocHook = stdenv.mkDerivation {
+    name = "test-cargoDocHook";
+    src = ./example-rust-project;
+    outputs = [
+      "out"
+      "devdoc"
+    ];
+    cargoBuildType = "release";
+    nativeBuildInputs = [
+      rustPlatform.cargoDocHook
+      cargo
+    ];
+    buildPhase = ''
+      runHook postBuild
+    '';
+    installPhase = ''
+      mkdir -p "$out"
+      runHook postInstall
+    '';
+    doInstallCheck = true;
+    installCheckPhase = ''
+      test -d "$devdoc/share/rustdoc/hello"
+    '';
+  };
 }
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 1f69bb92e213..280e569a52b3 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -71,6 +71,7 @@
         cargoSetupHook
         maturinBuildHook
         bindgenHook
+        cargoDocHook
         ;
     };
 })
