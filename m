From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: 3.6.3 -> 4.1.0, build from source
Date: Sun, 20 Sep 2026 04:23:36 +0000
Message-ID: <565131.patch.e4891503e4d0@nixpkgs.nixlore.dev>
In-Reply-To: <565131@nixpkgs.nixlore.dev>
References: <565131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565131/commits/e4891503e4d0eb1a28d9c308be4e9c1d6f53f526
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 105 +++++++++++++----------
 pkgs/by-name/fe/fermyon-spin/update.py   |  54 ------------
 2 files changed, 60 insertions(+), 99 deletions(-)
 delete mode 100755 pkgs/by-name/fe/fermyon-spin/update.py

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 40b6807b480b..90c7ba73085c 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -1,75 +1,90 @@
 {
   lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  gcc-unwrapped,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  openssl,
   zlib,
+  stdenv,
+  installShellFiles,
+  testers,
+  nix-update-script,
+  fermyon-spin,
+  buildPackages,
 }:
 
-let
-  system = stdenv.hostPlatform.system;
-
-  platform =
-    {
-      x86_64-linux = "linux-amd64";
-      aarch64-linux = "linux-aarch64";
-      aarch64-darwin = "macos-aarch64";
-    }
-    .${system} or (throw "Unsupported system: ${system}");
-
-  packageHashes = {
-    x86_64-linux = "sha256-ruuJL5TPhh9TAlRvqgvaqCzEvjBTliEpl0am3AEfO1o=";
-    aarch64-linux = "sha256-slGinVD6XiOskkl9DdmVzmlPecQgxQG0vuE3I3nD/Sk=";
-    aarch64-darwin = "sha256-BNm1MxrNM6BlggsaDUl6nRhhHMU9LojZYtYKoLkNFV0=";
-  };
-
-  packageHash = packageHashes.${system} or (throw "Unsupported system: ${system}");
-in
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fermyon-spin";
   version = "4.1.0";
 
-  # Use fetchurl rather than fetchzip as these tarballs are built by the project
-  # and not by GitHub (and thus are stable) - this simplifies the update script
-  # by allowing it to use the output of `nix store prefetch-file`.
-  src = fetchurl {
-    url = "https://github.com/spinframework/spin/releases/download/v${finalAttrs.version}/spin-v${finalAttrs.version}-${platform}.tar.gz";
-    hash = packageHash;
+  src = fetchFromGitHub {
+    owner = "spinframework";
+    repo = "spin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GeomzOM9ihGv4iPb95PEBXFre6oOsJfNKEef4MinBmg=";
   };
 
-  sourceRoot = ".";
+  cargoHash = "sha256-EIrbvZkWxsJTzrLDZuzmQ1UmwAbVZwTv/DhA+o0pUlY=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    installShellFiles
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    gcc-unwrapped.lib
+  buildInputs = [
+    openssl
     zlib
   ];
 
-  installPhase = ''
-    runHook preInstall
+  env = {
+    # Spin's build.rs attempts to run rustup to compile wasm test fixtures unless disabled
+    BUILD_SPIN_EXAMPLES = "0";
+
+    # for new releases:
+    # curl -s https://api.github.com/repos/spinframework/spin/commits/v${finalAttrs.version} | jq '{ sha: .sha[0:8], date: .commit.committer.date[0:10], ts: .commit.committer.date }'
+    VERGEN_GIT_SHA = "c0b3726a";
+    VERGEN_GIT_COMMIT_DATE = "2026-08-25";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-08-25T21:29:56Z";
+    VERGEN_GIT_BRANCH = "main";
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.buildPlatform.isLinux) {
+    # cc-rs erroneously passes -static to host C builds when CARGO_CFG_TARGET_FEATURE contains
+    # crt-static. This supplies static glibc so libsql-sqlite3-parser can link its build-time rlemon tool.
+    HOST_CFLAGS = "-L${buildPackages.glibc.static}/lib";
+
+    # GCC's static libstdc++.a lacks PIC relocations on x86_64, which breaks rustc's default static-pie linking.
+    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
+      "-C relocation-model=static -C link-arg=-no-pie";
+  };
 
-    mkdir -p $out/bin
-    cp ./spin $out/bin
+  # Integration tests require network access, container engines, or wasm32-* compilation targets
+  doCheck = false;
 
-    runHook postInstall
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd spin \
+      --bash <(COMPLETE=bash $out/bin/spin) \
+      --fish <(COMPLETE=fish $out/bin/spin) \
+      --zsh <(COMPLETE=zsh $out/bin/spin)
   '';
 
   passthru = {
-    inherit packageHashes; # needed by updateScript
-    updateScript = ./update.py;
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Framework for building, deploying, and running fast, secure, and composable cloud microservices with WebAssembly";
     homepage = "https://github.com/spinframework/spin";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    changelog = "https://github.com/spinframework/spin/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "spin";
-    maintainers = [ ];
-    platforms = builtins.attrNames packageHashes;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/fe/fermyon-spin/update.py b/pkgs/by-name/fe/fermyon-spin/update.py
deleted file mode 100755
index 7fbff7d295f2..000000000000
--- a/pkgs/by-name/fe/fermyon-spin/update.py
+++ /dev/null
@@ -1,54 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p python3 bash nix-update jq
-import subprocess
-from os.path import join, dirname
-
-# Outer keys are as in Nix, the inner dict's values are as in upstream.
-# We set oldHash and newHash fields in the inner dict later.
-systems = {
-  "x86_64-linux": {"os": "linux", "arch": "amd64"},
-  "aarch64-linux": {"os": "linux", "arch": "aarch64"},
-  "aarch64-darwin": {"os": "macos", "arch": "aarch64"},
-}
-
-# This will set the version correctly,
-# and will also set the hash for one of the systems.
-subprocess.run([
-  "nix-update",
-  "fermyon-spin",
-  "--version-regex",
-  r"^v([\d\.]*)",
-  "--url",
-  "https://github.com/spinframework/spin"
-])
-
-newVer = subprocess.run(
-  ["nix-instantiate", "--eval", "--raw", "-A", "fermyon-spin.version"], capture_output=True, encoding="locale"
-).stdout
-
-for nixTuple in systems:
-  url = (
-    "https://github.com/spinframework/spin/releases/download/v"
-    f"{newVer}/spin-v{newVer}-{systems[nixTuple]['os']}-{systems[nixTuple]['arch']}.tar.gz"
-  )
-
-  systems[nixTuple]["oldHash"] = subprocess.run(
-    ["nix-instantiate", "--eval", "--raw", "-A", f"fermyon-spin.passthru.packageHashes.{nixTuple}"],
-    capture_output=True,
-    encoding="locale",
-  ).stdout
-
-  systems[nixTuple]["newHash"] = subprocess.run(
-    ["bash", "-c", f"nix store prefetch-file {url} --json | jq -r '.hash'"],
-    capture_output=True,
-    encoding="locale",
-  ).stdout.strip()  # Has a newline
-
-with open(join(dirname(__file__), "package.nix"), "r") as f:
-  file = f.read()
-
-for nixTuple in systems:
-  file = file.replace(systems[nixTuple]["oldHash"], systems[nixTuple]["newHash"])
-
-with open(join(dirname(__file__), "package.nix"), "w") as f:
-  f.write(file)
