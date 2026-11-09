From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerofs: fix build with system aws-lc
Date: Mon, 09 Nov 2026 22:31:44 +0000
Message-ID: <585740.patch.f9ba727f7f29@nixpkgs.nixlore.dev>
In-Reply-To: <585740@nixpkgs.nixlore.dev>
References: <585740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585740/commits/f9ba727f7f29287e7f259c03890620783afdadb3
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerofs/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zerofs/package.nix b/pkgs/by-name/ze/zerofs/package.nix
index 5474c243125b..939a68c1b0d3 100644
--- a/pkgs/by-name/ze/zerofs/package.nix
+++ b/pkgs/by-name/ze/zerofs/package.nix
@@ -3,6 +3,10 @@
   lib,
   cmake,
   fetchFromGitHub,
+  aws-lc,
+  rust-jemalloc-sys,
+  zstd,
+  pkg-config,
   nix-update-script,
   rustPlatform,
   versionCheckHook,
@@ -23,7 +27,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-djeu78G0T44mULNieHlC4Dx/Zdrwcyf9DXG1Ia9dTao=";
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    rust-jemalloc-sys
+    zstd
+  ];
 
   env = {
     RUSTFLAGS = "--cfg tokio_unstable";
