From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: only set RUSTFLAGS if non-empty
Date: Tue, 25 Nov 2025 17:21:42 +0000
Message-ID: <464992.patch.800aea71a4d4@nixpkgs.nixlore.dev>
In-Reply-To: <464992@nixpkgs.nixlore.dev>
References: <464992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464992/commits/800aea71a4d48e290ee21faa804412e6be03ece2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the refactor of `buildRustPackage` caused `RUSTFLAGS` to be defined in the environment unconditionally, often resulting in an empty string (`RUSTFLAGS=""`).

When `RUSTFLAGS` is set (even to an empty string), Cargo prioritizes it and ignores `CARGO_TARGET_<TRIPLE>_RUSTFLAGS`. This behavior broke packages like `cosmic-comp` that rely on target-specific flags for linking libraries (e.g., `libEGL`).

This change calculates the flags beforehand and uses `lib.optionalAttrs` to ensure `RUSTFLAGS` is only added to the environment if it contains a value. This restores the ability for Cargo to fall back to target-specific configuration variables.
---
 .../rust/build-rust-package/default.nix       | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 7ad39a58935c..b34533e93ccd 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -81,7 +81,6 @@ lib.extendMkDerivation {
       buildAndTestSubdir ? null,
       ...
     }@args:
-
     assert lib.assertMsg useFetchCargoVendor
       "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it";
 
@@ -89,17 +88,21 @@ lib.extendMkDerivation {
       "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it"
       true;
     {
-      env = {
-        PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
-        RUST_LOG = logLevel;
-        RUSTFLAGS =
-          lib.optionalString (
-            stdenv.hostPlatform.isDarwin && buildType == "debug"
-          ) "-C split-debuginfo=packed "
-          # Workaround the existing RUSTFLAGS specified as a list.
-          + interpolateString (args.RUSTFLAGS or "");
-      }
-      // args.env or { };
+      env =
+        let
+          rustFlags =
+            lib.optionalString (
+              stdenv.hostPlatform.isDarwin && buildType == "debug"
+            ) "-C split-debuginfo=packed "
+            # Workaround the existing RUSTFLAGS specified as a list.
+            + interpolateString (args.RUSTFLAGS or "");
+        in
+        {
+          PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
+          RUST_LOG = logLevel;
+        }
+        // lib.optionalAttrs (rustFlags != "") { RUSTFLAGS = rustFlags; }
+        // args.env or { };
 
       cargoDeps =
         if cargoVendorDir != null then
