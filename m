From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbox: 4.51.4 -> 4.52.0
Date: Fri, 18 Sep 2026 21:00:17 +0000
Message-ID: <564712.patch.833518343daf@nixpkgs.nixlore.dev>
In-Reply-To: <564712@nixpkgs.nixlore.dev>
References: <564712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564712/commits/833518343daf7af825cd823bd8eca1d360b70d42
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/breez-sdk-spark.nix | 58 ++++++++++++++++++++++
 pkgs/by-name/bi/bitbox/package.nix         | 14 ++++--
 2 files changed, 69 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/bi/bitbox/breez-sdk-spark.nix

diff --git a/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix b/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
new file mode 100644
index 000000000000..fe22ec9ab421
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  protobuf,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "breez-sdk-spark";
+  # Must match github.com/breez/breez-sdk-spark-go in BitBox's go.mod.
+  version = "0.25.0";
+
+  src = fetchFromGitHub {
+    owner = "breez";
+    repo = "spark-sdk";
+    tag = finalAttrs.version;
+    hash = "sha256-dNJjdzAxm5tjeM5DTozOat7QH6oRz0lgNvN802mppAM=";
+  };
+
+  cargoHash = "sha256-Dfok3pCFqPLrtx9mV8AshyZ2cGOPUTo/aIzudIPihE8=";
+
+  # Let the Nix linker wrapper set RPATHs without retaining the Rust toolchain.
+  env.CARGO_PROFILE_RELEASE_RPATH = "false";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "breez-sdk-bindings"
+    "--lib"
+  ];
+
+  # The bindings crate does not contain tests.
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/${stdenv.hostPlatform.rust.rustcTarget}/release/libbreez_sdk_spark_bindings.so \
+      $out/lib/libbreez_sdk_spark_bindings.so
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Rust library for the Breez SDK Spark bindings";
+    homepage = "https://github.com/breez/spark-sdk";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tensor5 ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index 3fa7ea448b46..fcf420a55459 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   runCommand,
   buildNpmPackage,
+  callPackage,
   clang,
   go,
   qt5,
@@ -12,6 +13,8 @@
 }:
 
 let
+  breez-sdk-spark = callPackage ./breez-sdk-spark.nix { };
+
   # Qt 6 doesn’t provide the rcc binary so we create an ad hoc package pulling
   # it from Qt 5.
   rcc = runCommand "rcc" { } ''
@@ -21,19 +24,24 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bitbox";
-  version = "4.51.4";
+  version = "4.52.0";
 
   src = fetchFromGitHub {
     owner = "BitBoxSwiss";
     repo = "bitbox-wallet-app";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-j2nGOGN3/U7Ii04XedupJuvPcMpvrTVAQi7eGPs45S8=";
+    hash = "sha256-urQjnrBcqTwP+xpcM0L8IpE/Vc+CQiN/2hE5jlBnzdU=";
   };
 
   postPatch = ''
     substituteInPlace frontends/qt/resources/linux/usr/share/applications/bitbox.desktop \
         --replace-fail 'Exec=BitBox %u' 'Exec=bitbox %u'
+
+    # Link against the Rust library built from source, not the vendored binary.
+    substituteInPlace vendor/github.com/breez/breez-sdk-spark-go/breez_sdk_spark/cgo.go \
+      --replace-fail "\''${SRCDIR}/lib/linux-amd64" '${lib.getLib breez-sdk-spark}/lib'
+    rm vendor/github.com/breez/breez-sdk-spark-go/breez_sdk_spark/lib/linux-amd64/libbreez_sdk_spark_bindings.so
   '';
 
   dontConfigure = true;
@@ -43,7 +51,7 @@ stdenv.mkDerivation rec {
     inherit version;
     inherit src;
     sourceRoot = "${src.name}/frontends/web";
-    npmDepsHash = "sha256-kIYyUeaTgj4dJXfAJ1+3WDIYSADFcs5ypRGTODlxwDI=";
+    npmDepsHash = "sha256-G8ZhBG9zdiFvkMVgjLFJcbFFpbqh6+q1xezv9fwwaAg=";
     installPhase = "cp -r build $out";
   };
 
