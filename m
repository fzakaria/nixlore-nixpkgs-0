From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] openshell-vm-driver: Add at 0.0.116
Date: Tue, 13 Oct 2026 08:52:32 +0000
Message-ID: <573533.patch.7dcfa30ec0af@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/7dcfa30ec0afc85dc2ff3eb586ccc0e2ef4ae8fe
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openshell-vm-driver/package.nix        | 38 +++++++++++++++++++
 pkgs/by-name/op/openshell/package.nix         |  4 +-
 2 files changed, 40 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/op/openshell-vm-driver/package.nix

diff --git a/pkgs/by-name/op/openshell-vm-driver/package.nix b/pkgs/by-name/op/openshell-vm-driver/package.nix
new file mode 100644
index 000000000000..e53a9f95ec48
--- /dev/null
+++ b/pkgs/by-name/op/openshell-vm-driver/package.nix
@@ -0,0 +1,38 @@
+{
+  pkgs,
+  ...
+}:
+let
+  libkrun = pkgs.libkrun.override {
+    withNet = true;
+    withBlk = true;
+  };
+in
+pkgs.openshell.overrideAttrs (oldAttrs: {
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [
+    pkgs.zstd
+  ];
+
+  preBuild = ''
+    export OPENSHELL_VM_RUNTIME_COMPRESSED_DIR="$NIX_BUILD_TOP/compressed"
+    mkdir -p "$OPENSHELL_VM_RUNTIME_COMPRESSED_DIR"
+    zstd -cf ${pkgs.gvproxy}/bin/gvproxy > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/gvproxy.zst
+    zstd -cf ${pkgs.libkrunfw}/lib/libkrunfw.so.5 > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/libkrunfw.so.5.zst
+    zstd -cf ${libkrun}/lib/libkrun.so > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/libkrun.so.zst
+    zstd -cf ${pkgs.umoci}/bin/umoci > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/umoci.zst
+    zstd -cf ${pkgs.openshell}/bin/openshell-sandbox > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/openshell-sandbox.zst
+  '';
+
+  postPatch = ''
+    # fill in package version to Cargo
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${pkgs.openshell.version}"'
+    substituteInPlace Cargo.toml \
+      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-driver-vm"]'
+  '';
+
+  meta.mainProgram = "openshell-vm-driver";
+})
diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 4a2a89ebd283..bab1d83067b2 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -39,9 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # fill in package version to Cargo
     substituteInPlace Cargo.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
-    # only build openshell-cli crate
+    # only build openshell-cli crate in addition to the server and sandbox so that the vm-driver can be built.
     substituteInPlace Cargo.toml \
-      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
+      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli", "crates/openshell-server", "crates/openshell-sandbox"]'
   '';
 
   env = {
