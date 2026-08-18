From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] ipv8-rust-tunnels: 0.1.44 -> 0.1.53
Date: Tue, 18 Aug 2026 15:18:21 +0000
Message-ID: <553966.patch.d4494e8d52f6@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/d4494e8d52f6caa0c3ef7f08144f5f5ccf7b088a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ipv8-rust-tunnels/default.nix             | 33 ++++++++++++-------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
index 355b777eb5f7..e0568f2b2a88 100644
--- a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
+++ b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
@@ -1,38 +1,49 @@
 {
   lib,
-  rustPlatform,
-  fetchPypi,
   buildPythonPackage,
+  fetchPypi,
+  perl,
+  rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ipv8-rust-tunnels";
-  version = "0.1.44";
+  version = "0.1.53";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "ipv8_rust_tunnels";
-    hash = "sha256-eHk8aCrcnyVGd3JRGQ950Bwryqt+TYx84MHAM2kWTis=";
+    hash = "sha256-A95LhuZoLHCW9IcDVnL/QyHursaUKC3GCIXkYHVdwIU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-axWG5cJtNaoZl7cG+Zyo1k+eA8pXHDWFgHqpTmQNHlo=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-aPLwXECgEumulnCc9dw/18EE+UUgw4uQ7FZAbe0IKAI=";
   };
 
   # pyo3 0.23 has no python 3.14 support yet.
-  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;
+  env = {
+    PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;
+    RUSTFLAGS = "--cfg tokio_unstable";
+  };
 
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
+    perl
   ];
 
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ipv8_rust_tunnels" ];
+
   meta = {
-    description = "A set of performance enhancements to the TunnelCommunity, the anonymization layer used in IPv8 and Tribler";
+    description = "Set of performance enhancements to the TunnelCommunity, the anonymization layer used in IPv8 and Tribler";
     homepage = "https://github.com/Tribler/ipv8-rust-tunnels";
+    changelog = "https://github.com/Tribler/ipv8-rust-tunnels/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ mlaradji ];
   };
-}
+})
