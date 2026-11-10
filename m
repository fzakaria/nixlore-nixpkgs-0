From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: fix build with system aws-lc and zstd
Date: Tue, 10 Nov 2026 00:07:27 +0000
Message-ID: <585791.patch.4c83a82ada22@nixpkgs.nixlore.dev>
In-Reply-To: <585791@nixpkgs.nixlore.dev>
References: <585791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585791/commits/4c83a82ada223f23686dc385b32e0703e49ee6f6
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 1292342b106a..9ddd3298338f 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -1,12 +1,15 @@
 {
   lib,
+  aws-lc,
   cacert,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
   rustPlatform,
   stdenv,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,6 +31,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontUseCargoParallelTests = true;
   __darwinAllowLocalNetworking = true;
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
   ];
