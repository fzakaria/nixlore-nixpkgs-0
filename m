From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: fix build with system libraries
Date: Mon, 09 Nov 2026 06:00:57 +0000
Message-ID: <585273.patch.a66bb71df703@nixpkgs.nixlore.dev>
In-Reply-To: <585273@nixpkgs.nixlore.dev>
References: <585273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585273/commits/a66bb71df7033728519bfea4fd6bfbb3541b6545
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 5b61a93d6450..fda18b1e0981 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -4,6 +4,9 @@
   nix-update-script,
   rustPlatform,
   stdenv,
+  pkg-config,
+  sqlite,
+  zstd,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +25,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1u++FcH6eQV8TEi6OwgA5VZL/7OKKYfplzoQOQWEVCU=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   cargoBuildFlags = [
