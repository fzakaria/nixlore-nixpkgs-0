From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpm-sequoia: build with openssl
Date: Tue, 08 Dec 2026 13:29:46 +0000
Message-ID: <599247.patch.817fd0798a4d@nixpkgs.nixlore.dev>
In-Reply-To: <599247@nixpkgs.nixlore.dev>
References: <599247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599247/commits/817fd0798a4d48ed9366a04a41ddab6c53db65a3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analogous to #598119
Openssl supports PQC algorithms, and will not break on nettle 4 transition.
The `nettle-sys` crate as used by default is incompatible with `nettle_4`.
---
 pkgs/by-name/rp/rpm-sequoia/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
index d638ee8bf32f..fb365af521e2 100644
--- a/pkgs/by-name/rp/rpm-sequoia/package.nix
+++ b/pkgs/by-name/rp/rpm-sequoia/package.nix
@@ -2,11 +2,10 @@
   stdenv,
   fetchFromGitHub,
   lib,
-  nettle,
+  openssl,
   nix-update-script,
   rustPlatform,
   pkg-config,
-  runCommand,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,7 +30,12 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
   ];
 
-  propagatedBuildInputs = [ nettle ];
+  buildInputs = [ openssl ];
+
+  buildNoDefaultFeatures = true; # default features builds nettle-sys
+  buildFeatures = [
+    "crypto-openssl"
+  ];
 
   # Tests will parse the symbols, on darwin we have two issues:
   # - library name is hardcoded to librpm_sequoia.so
@@ -43,8 +47,13 @@ rustPlatform.buildRustPackage rec {
     "dev"
   ];
 
-  # Ensure the generated .pc file gets the correct prefix
-  env.PREFIX = placeholder "out";
+  env = {
+    # Ensure the generated .pc file gets the correct prefix
+    PREFIX = placeholder "out";
+    # https://github.com/rpm-software-management/rpm-sequoia/blob/8e0b76e1e75c83d7d8e6f38976b0c83b52ebe7ee/tests/symbols.rs#L12-L15
+    # unit tests by default re-invoke `cargo build`, which ignores nixpkgs custom build flags (such as using openssl instead of nettle backend)
+    TEST_DONT_BUILD_LIB = true;
+  };
 
   # Install extra files, the same as this is done on fedora:
   # https://src.fedoraproject.org/rpms/rust-rpm-sequoia/blob/f41/f/rust-rpm-sequoia.spec#_81
