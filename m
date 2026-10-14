From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/82] sentry-cli: add libgit2 and zstd to inputs
Date: Wed, 14 Oct 2026 12:58:24 +0000
Message-ID: <574002.patch.5b801159d40e@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/5b801159d40e7369750192dd49fa17d73b8e4d9c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required due to https://github.com/NixOS/nixpkgs/pull/537108.
---
 pkgs/by-name/se/sentry-cli/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 942bc45df0cd..272a19a37941 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -3,7 +3,9 @@
   fetchFromGitHub,
   lib,
   installShellFiles,
+  libgit2,
   openssl,
+  zstd,
   pkg-config,
   stdenv,
   swift,
@@ -29,10 +31,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (replaceVars ./fix-swift-lib-path.patch { swiftLib = lib.getLib swift; })
   ];
 
-  cargoHash = "sha256-CwULTOZN2TTpB8heLuegID38ub6J3XoiY7l7UW1VcGo=";
+  postPatch =
+    # The version of libgit2-sys used by sentry-cli doesn’t support the version of libgit2 packaged in Nixpkgs,
+    # but it works, so use it anyway. This can be dropped once sentry-cli updates its dependencies.
+    ''
+      substituteInPlace ../sentry-*-vendor/source-registry-0/libgit2-sys-*/build.rs \
+        --replace-fail '"1.7.2".."1.8.0"' '"1.7.2"..="${lib.getVersion libgit2}"'
+    '';
 
-  # Needed to get openssl-sys to use pkgconfig.
-  env.OPENSSL_NO_VENDOR = 1;
+  cargoHash = "sha256-CwULTOZN2TTpB8heLuegID38ub6J3XoiY7l7UW1VcGo=";
 
   # By default including `swiftpm` in `nativeBuildInputs` will take over `buildPhase`
   dontUseSwiftpmBuild = true;
@@ -50,7 +57,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     swiftpm
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+    zstd
+  ];
 
   nativeCheckInputs = [ gitMinimal ];
 
