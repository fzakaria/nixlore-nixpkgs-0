From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.buildRustPackage: remove unused useFetchCargoVendor logic
Date: Sat, 24 Oct 2026 00:04:11 +0000
Message-ID: <578099.patch.78fd2bc0dd49@nixpkgs.nixlore.dev>
In-Reply-To: <578099@nixpkgs.nixlore.dev>
References: <578099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578099/commits/78fd2bc0dd49f1272cf66e82229c3f8d42190d52
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This warning has been in place for over a year. Remove it.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/rust/build-rust-package/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 73692a928685..4239fac61b13 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -35,7 +35,6 @@ lib.extendMkDerivation {
     "depsExtraArgs"
     "cargoUpdateHook"
     "cargoLock"
-    "useFetchCargoVendor"
     "RUSTFLAGS"
   ];
 
@@ -56,7 +55,6 @@ lib.extendMkDerivation {
       cargoDepsHook ? "",
       buildType ? "release",
       meta ? { },
-      useFetchCargoVendor ? true,
       cargoDeps ? null,
       cargoHash ? null,
       cargoLock ? null,
@@ -79,13 +77,6 @@ lib.extendMkDerivation {
       ...
     }@args:
 
-    assert
-      useFetchCargoVendor
-      || throw "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it";
-
-    assert lib.warnIf (args ? useFetchCargoVendor)
-      "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it"
-      true;
     {
       env =
         let
