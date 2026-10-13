From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust: build script overrides
Date: Tue, 13 Oct 2026 20:53:05 +0000
Message-ID: <573765.patch.29c02978b957@nixpkgs.nixlore.dev>
In-Reply-To: <573765@nixpkgs.nixlore.dev>
References: <573765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573765/commits/29c02978b957fd6463d8105238408e10f4034760
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/hooks/cargo-setup-hook.sh            | 22 ++++++++++++++++++-
 pkgs/build-support/rust/hooks/default.nix     |  7 ++++++
 pkgs/build-support/rust/native.nix            | 10 +++++++++
 .../compilers/rust/make-rust-platform.nix     |  2 ++
 4 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/rust/native.nix

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 4ba6760a1a23..2ec2ac576c8c 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -86,10 +86,30 @@ cargoSetupPostPatchHook() {
     echo "Finished cargoSetupPostPatchHook"
 }
 
+cargoBuildScriptOverrides() {
+  if [[ -n "$__structuredAttrs" ]]; then
+    if jq -e '. | has("rustNativeDeps")' "$NIX_ATTRS_JSON_FILE" > /dev/null; then
+      echo "cargoBuildScriptOverrides"
+    else
+      return 0
+    fi
+  fi
+
+  mkdir -p .cargo
+
+  jq \
+    --arg target '@rustcTargetSpec@' \
+    '.rustNativeDeps | { target: { $target: . } }' \
+    "$NIX_ATTRS_JSON_FILE" > .cargo/config.json
+
+  cat .cargo/config.json
+  cat .cargo/config.json | jsontoml > .cargo/config.toml
+}
+
 if [ -z "${dontCargoSetupPostUnpack-}" ]; then
   postUnpackHooks+=(cargoSetupPostUnpackHook)
 fi
 
 if [ -z ${cargoVendorDir-} ]; then
-  postPatchHooks+=(cargoSetupPostPatchHook)
+  postPatchHooks+=(cargoSetupPostPatchHook cargoBuildScriptOverrides)
 fi
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d17c6c0b4a12..b7064d593919 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -1,5 +1,7 @@
 {
   cargo-nextest,
+  jq,
+  go-toml,
   clang,
   diffutils,
   lib,
@@ -75,7 +77,12 @@
 
   cargoSetupHook = makeSetupHook {
     name = "cargo-setup-hook.sh";
+    propagatedBuildInputs = [
+      jq
+      go-toml
+    ];
     substitutions = {
+      inherit (stdenv.targetPlatform.rust) rustcTargetSpec;
       defaultConfig = ../fetchcargo-default-config.toml;
 
       # Specify the stdenv's `diff` by abspath to ensure that the user's build
diff --git a/pkgs/build-support/rust/native.nix b/pkgs/build-support/rust/native.nix
new file mode 100644
index 000000000000..62c5352f5901
--- /dev/null
+++ b/pkgs/build-support/rust/native.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  libgit2,
+}:
+{
+  libgit2-sys = {
+    rustc-link-lib = [ "git2" ];
+    rustc-link-search = [ "${libgit2.lib}/lib" ];
+  };
+}
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 254ae918bbf6..249b84646fff 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -57,6 +57,8 @@
         inherit runCommand rustc;
       };
 
+      native = callPackage ../../../build-support/rust/native.nix { };
+
       # Hooks
       inherit
         (callPackages ../../../build-support/rust/hooks {
