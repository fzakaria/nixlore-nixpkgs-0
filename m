From: "Henri Peurasaari" <henri.peurasaari@alumni.helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmc-cli: 1.1.3 -> 1.2.0
Date: Tue, 10 Nov 2026 18:10:40 +0000
Message-ID: <586303.patch.a9702f5360a8@nixpkgs.nixlore.dev>
In-Reply-To: <586303@nixpkgs.nixlore.dev>
References: <586303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586303/commits/a9702f5360a80b49c0d7fa61f6cf9dfabde09e54
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automated upgrade failed due to significant changes to buildtime
dependencies.
---
 pkgs/by-name/tm/tmc-cli/package.nix | 43 ++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
index 6d42475f0879..24173b14f01a 100644
--- a/pkgs/by-name/tm/tmc-cli/package.nix
+++ b/pkgs/by-name/tm/tmc-cli/package.nix
@@ -3,31 +3,60 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  pkg-config,
-  zstd,
   writableTmpDirAsHomeHook,
   versionCheckHook,
+  pkg-config,
+  zstd,
+  aws-lc,
+  gitMinimal,
+  cmake,
+  libclang,
+  boringssl,
+  cacert,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tmc-cli";
-  version = "1.1.3";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "rage";
     repo = "tmc-cli-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P6jlj9HWZ09vAw7EVT8po49eWGkGv/ppvKwnq06t2A0=";
+    hash = "sha256-Not6jDgMtGi5DngzyoClP29JvDsHdERsmZrFLcqiQGw=";
   };
 
-  cargoHash = "sha256-YUIEKr1nQij4f/4kOeJq6AgqeQq+U3bOBTJaJM2Bs2Y=";
+  cargoHash = "sha256-9Gb0v7h6kHaPuC2wouLqwchgDbyljFWNCywEaDChSBI=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    gitMinimal
+    cmake
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    zstd
+    aws-lc
+    libclang.lib
+    boringssl
+  ];
+
+  env = {
+    LIBCLANG_PATH = "${libclang.lib}/lib";
+    BORING_BSSL_PATH = boringssl;
+    BORING_BSSL_INCLUDE_PATH = "${boringssl.dev}/include";
+  };
 
-  buildInputs = [ zstd ];
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/boring-sys-*/build/main.rs $cargoDepsCopy/*/quiche-*/src/build.rs \
+      --replace-fail "cargo:rustc-link-lib=static=crypto" "cargo:rustc-link-lib=dylib=crypto" \
+      --replace-fail "cargo:rustc-link-lib=static=ssl" "cargo:rustc-link-lib=dylib=ssl"
+  '';
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
+    cacert
   ];
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
