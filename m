From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] rust/buildRustPackage: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:15:01 +0000
Message-ID: <519141.patch.4dfb422921c4@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/4dfb422921c47b06ade4628c05c0d32e8932fca7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index be511e775784..77186ccdb9e4 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -16,19 +16,30 @@
 }:
 
 let
-  getOptionalAttrs =
-    names: attrs: lib.getAttrs (lib.intersectLists names (lib.attrNames attrs)) attrs;
+  inherit (lib)
+    attrNames
+    concatMapStringsSep
+    extendMkDerivation
+    filter
+    getAttrs
+    intersectLists
+    isList
+    optionalString
+    optionals
+    warnIf
+    ;
+  getOptionalAttrs = names: attrs: getAttrs (intersectLists names (attrNames attrs)) attrs;
 
   interpolateString =
     s:
-    if lib.isList s then
-      lib.concatMapStringsSep " " (s: "${s}") (lib.filter (s: s != null) s)
+    if isList s then
+      concatMapStringsSep " " (s: "${s}") (filter (s: s != null) s)
     else if s == null then
       ""
     else
       "${s}";
 in
-lib.extendMkDerivation {
+extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
   excludeDrvArgNames = [
@@ -82,7 +93,7 @@ lib.extendMkDerivation {
       useFetchCargoVendor
       || throw "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it";
 
-    assert lib.warnIf (args ? useFetchCargoVendor)
+    assert warnIf (args ? useFetchCargoVendor)
       "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it"
       true;
     {
@@ -95,7 +106,7 @@ lib.extendMkDerivation {
           RUST_LOG = logLevel;
           # Prevent shadowing *_RUSTFLAGS environment variables
           ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
-            lib.optionalString isDarwinDebug "-C split-debuginfo=packed "
+            optionalString isDarwinDebug "-C split-debuginfo=packed "
             # Workaround the existing RUSTFLAGS specified as a list.
             + interpolateString (args.RUSTFLAGS or "");
         }
@@ -147,7 +158,7 @@ lib.extendMkDerivation {
 
       nativeBuildInputs =
         nativeBuildInputs
-        ++ lib.optionals auditable [
+        ++ optionals auditable [
           (buildPackages.cargo-auditable-cargo-wrapper.override {
             inherit cargo cargo-auditable;
           })
@@ -161,7 +172,7 @@ lib.extendMkDerivation {
           cargo
         ];
 
-      buildInputs = buildInputs ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+      buildInputs = buildInputs ++ optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
 
       patches = cargoPatches ++ patches;
 
@@ -178,7 +189,7 @@ lib.extendMkDerivation {
       meta = meta // {
         badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
         # default to Rust's platforms
-        platforms = lib.intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
+        platforms = intersectLists meta.platforms or lib.platforms.all rustc.targetPlatforms;
       };
     };
 }
