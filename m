From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-tuwunel: fix rustc leaking into closure
Date: Sun, 16 Nov 2025 21:59:36 +0000
Message-ID: <462394.patch.2d9f905dacbf@nixpkgs.nixlore.dev>
In-Reply-To: <462394@nixpkgs.nixlore.dev>
References: <462394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462394/commits/2d9f905dacbf4e4860e5022e82c9c86bbfd2f30f
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-tuwunel/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index c7f7d29978ed..95add6aec864 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   rustPlatform,
+  rustc-unwrapped,
   fetchFromGitHub,
   pkg-config,
   libredirect,
@@ -19,6 +20,7 @@
   liburing,
   nixosTests,
   writeTextFile,
+  removeReferencesTo,
 }:
 let
   rust-jemalloc-sys' = rust-jemalloc-sys.override {
@@ -101,6 +103,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
+    removeReferencesTo
   ];
 
   buildInputs = [
@@ -158,6 +161,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   doCheck = true;
 
+  postInstall = ''
+    # fix rustc leaking into the runtime closure (it writes crate compilation commands into the executable)
+    remove-references-to -t ${rustc-unwrapped} $out/bin/tuwunel
+  '';
+
   passthru = {
     rocksdb = rocksdb'; # make used rocksdb version available (e.g., for backup scripts)
     updateScript = nix-update-script { };
