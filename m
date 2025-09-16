From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: add overridable global RUSTFLAGS
Date: Tue, 16 Sep 2025 00:20:13 +0000
Message-ID: <443299.patch.a1d2240eebf5@nixpkgs.nixlore.dev>
In-Reply-To: <443299@nixpkgs.nixlore.dev>
References: <443299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443299/commits/a1d2240eebf50667a42b18c577c6a6f221e23e83
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 06f96b75ce05..f0252583d065 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -13,6 +13,7 @@
   buildPackages,
   rustc,
   windows,
+  GLOBAL_RUSTFLAGS ? "",
 }:
 
 let
@@ -97,10 +98,10 @@ lib.extendMkDerivation {
           PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
           RUST_LOG = logLevel;
           # Prevent shadowing *_RUSTFLAGS environment variables
-          ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
-            lib.optionalString isDarwinDebug "-C split-debuginfo=packed "
+          ${if args ? RUSTFLAGS || GLOBAL_RUSTFLAGS != "" || isDarwinDebug then "RUSTFLAGS" else null} =
+            (lib.optionalString isDarwinDebug "-C split-debuginfo=packed ")
             # Workaround the existing RUSTFLAGS specified as a list.
-            + interpolateString (args.RUSTFLAGS or "");
+            + interpolateString (args.RUSTFLAGS or GLOBAL_RUSTFLAGS);
         }
         // args.env or { };
 
