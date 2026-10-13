From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosenpass: add riscv64-linux support
Date: Tue, 13 Oct 2026 09:12:06 +0000
Message-ID: <573539.patch.e4c5b91cc6ce@nixpkgs.nixlore.dev>
In-Reply-To: <573539@nixpkgs.nixlore.dev>
References: <573539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573539/commits/e4c5b91cc6ceb1c29143c0ee46a56efe35f36ab4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosenpass/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ro/rosenpass/package.nix b/pkgs/by-name/ro/rosenpass/package.nix
index 5555f1be6378..b568748e9726 100644
--- a/pkgs/by-name/ro/rosenpass/package.nix
+++ b/pkgs/by-name/ro/rosenpass/package.nix
@@ -32,6 +32,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ libsodium ];
 
+  # liboqs 0.8.0 does not recognize riscv64
+  # https://github.com/open-quantum-safe/liboqs/pull/1641
+  postPatch = lib.optionalString stdenv.hostPlatform.isRiscV64 ''
+    substituteInPlace $cargoDepsCopy/*/oqs-sys-*/liboqs/CMakeLists.txt \
+      --replace-fail 'elseif(OQS_PERMIT_UNSUPPORTED_ARCHITECTURE)' \
+      'elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "riscv")
+        set(ARCH "riscv")
+    elseif(OQS_PERMIT_UNSUPPORTED_ARCHITECTURE)'
+  '';
+
   # nix defaults to building for aarch64 _without_ the armv8-a
   # crypto extensions, but liboqs depends on these
   preBuild = lib.optionalString stdenv.hostPlatform.isAarch64 ''
@@ -59,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-linux"
     ];
     mainProgram = "rosenpass";
