From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: Fix Windows pthread handling
Date: Thu, 30 Oct 2025 19:14:49 +0000
Message-ID: <457066.patch.7bbeceb22809@nixpkgs.nixlore.dev>
In-Reply-To: <457066@nixpkgs.nixlore.dev>
References: <457066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457066/commits/7bbeceb22809e0613c846796ab8cf755e4a112f0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 7efbc8a9ea36..e71aba65a9e6 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -81,6 +81,9 @@ lib.extendMkDerivation {
     lib.optionalAttrs (stdenv.hostPlatform.isDarwin && buildType == "debug") {
       RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
     }
+    // lib.optionalAttrs (stdenv.hostPlatform.isMinGW) {
+      RUSTFLAGS = "-L native=${windows.pthreads}/lib" + (args.RUSTFLAGS or "");
+    }
     // {
       cargoDeps =
         if cargoVendorDir != null then
@@ -139,8 +142,6 @@ lib.extendMkDerivation {
           cargo
         ];
 
-      buildInputs = buildInputs ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
-
       patches = cargoPatches ++ patches;
 
       PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
