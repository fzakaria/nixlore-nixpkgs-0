From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] g3proxy: 1.10.4 -> 1.11.9
Date: Sat, 19 Jul 2025 23:39:54 +0000
Message-ID: <426783.patch.2eb6e9977f79@nixpkgs.nixlore.dev>
In-Reply-To: <426783@nixpkgs.nixlore.dev>
References: <426783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426783/commits/2eb6e9977f796487c52221cccfd7927270830daf
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g3/g3proxy/package.nix | 42 ++++++++++++++++-------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/g3/g3proxy/package.nix b/pkgs/by-name/g3/g3proxy/package.nix
index b9dcdad4c4e5..33e1cf636030 100644
--- a/pkgs/by-name/g3/g3proxy/package.nix
+++ b/pkgs/by-name/g3/g3proxy/package.nix
@@ -7,51 +7,57 @@
   python3,
   lua5_4,
   capnproto,
-  cmake,
+  openssl,
+  rust-bindgen,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
-  pname = "g3";
-  version = "v1.10.4";
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "g3proxy";
+  version = "1.11.9";
 
   src = fetchFromGitHub {
     owner = "bytedance";
     repo = "g3";
-    tag = "g3proxy-${version}";
-    hash = "sha256-uafKYyzjGdtC+oMJG1wWOvgkSht/wTOzyODcPoTfOnU=";
+    tag = "g3proxy-v${finalAttrs.version}";
+    hash = "sha256-N6Fvdc+Vj7S9CgBby9unKBVBoM9pPlmfyJPxY3KdSXg=";
   };
 
-  cargoHash = "sha256-NbrJGGnpZkF7ZX3MqrMsZ03tWkN/nqWahh00O3IJGOw=";
+  cargoHash = "sha256-bLzkA50XiIUrGyKZ3upo2psjFnjUNups0aIEou+J5IA=";
   useFetchCargoVendor = true;
 
-  # TODO: can we unvendor AWS LC somehow?
-  buildFeatures = [
-    "vendored-aws-lc"
-    "rustls-aws-lc"
+  cargoBuildFlags = [
+    "-p"
+    "g3proxy"
   ];
-
-  # aws-lc/crypto compilation will trigger `strictoverflow` errors.
-  hardeningDisable = [ "strictoverflow" ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
 
   nativeBuildInputs = [
     pkg-config
-    rustPlatform.bindgenHook
     python3
     capnproto
-    cmake
+    rust-bindgen
   ];
 
   buildInputs = [
     c-ares
     lua5_4
+    openssl
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^g3proxy-v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Enterprise-oriented Generic Proxy Solutions";
     homepage = "https://github.com/bytedance/g3";
-    changelog = "https://github.com/bytedance/g3/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/bytedance/g3/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ raitobezarius ];
     mainProgram = "g3proxy";
   };
-}
+})
