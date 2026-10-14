From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/82] handy: use Apple Intelligence on Darwin
Date: Wed, 14 Oct 2026 12:58:18 +0000
Message-ID: <574002.patch.9f680dd5c08e@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/9f680dd5c08e865165d3c2fa0e852b9608d8f1a8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../handy/add-plugin-path-for-swift-macros.patch   | 14 ++++++++++++++
 pkgs/by-name/ha/handy/package.nix                  | 14 ++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ha/handy/add-plugin-path-for-swift-macros.patch

diff --git a/pkgs/by-name/ha/handy/add-plugin-path-for-swift-macros.patch b/pkgs/by-name/ha/handy/add-plugin-path-for-swift-macros.patch
new file mode 100644
index 000000000000..50f576560a7e
--- /dev/null
+++ b/pkgs/by-name/ha/handy/add-plugin-path-for-swift-macros.patch
@@ -0,0 +1,14 @@
+diff --git a/src-tauri/build.rs b/src-tauri/build.rs
+index 9f8ada79ec..1f020aa6a0 100644
+--- a/src-tauri/build.rs
++++ b/src-tauri/build.rs
+@@ -483,6 +483,9 @@ fn build_apple_intelligence_bridge() {
+             // `-parse-as-library` keeps the compilation in library mode so
+             // no `_main` is emitted. See:
+             //   https://forums.swift.org/t/main-in-a-single-swift-file/63079
++            "-external-plugin-path",
++            "@open-apple-macros@/lib/swift/host/plugins#@open-apple-macros@/libexec/swift/plugins/OpenAppleMacrosServer",
++            "-disable-sandbox", // Because Nixpkgs builds already happen in a sandbox.
+             "-parse-as-library",
+             "-target",
+             "arm64-apple-macosx11.0",
diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index ff723fd778c1..0de03748984d 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -15,6 +15,8 @@
   makeBinaryWrapper,
   swift,
   apple-sdk_26,
+  open-apple-macros,
+  replaceVars,
   symlinkJoin,
   nix-update-script,
 
@@ -73,6 +75,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeInstallInputs = [ jq ];
 
+  patches =
+    # Use apple-open-macros to enable using Apple Intelligence on Darwin.
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      (replaceVars ./add-plugin-path-for-swift-macros.patch {
+        inherit open-apple-macros;
+      })
+    ];
+
   postPatch = ''
     patch_json() {
       local file=$1 filter=$2
@@ -94,10 +104,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     find "$cargoDepsCopy" -path "*/ferrous-opencc-*/build.rs" \
       -exec sed -i -e '/cbindgen::Builder::new/{:l;/write_to_file/!{N;bl};d}' {} +
 
-    # FoundationModels requires macros that are only shipped with Xcode. The 26.x SDK in Nixpkgs does not have them.
-    substituteInPlace src-tauri/build.rs \
-      --replace-fail 'has_foundation_models = framework_path.exists()' ' has_foundation_models = false'
-
     # Disable the in-app updater
     substituteInPlace src/components/update-checker/UpdateChecker.tsx \
       --replace-fail 'settings?.update_checks_enabled ?? false' 'false'
