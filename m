From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] trailbase: fix build due to system libraries
Date: Tue, 29 Sep 2026 15:29:50 +0000
Message-ID: <568299.patch.132540d7064c@nixpkgs.nixlore.dev>
In-Reply-To: <568299@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299/commits/132540d7064cbd93444bcb943bf8fb9ac142d6e3
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/tr/trailbase/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 45da2e9312b7..f8a05e6d1d8c 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchPnpmDeps,
+  aws-lc,
   pkg-config,
   protobuf,
   cmake,
@@ -11,6 +12,8 @@
   python3,
   geos,
   nodejs,
+  sqlite,
+  zstd,
   pnpm_11,
   pnpmConfigHook,
   versionCheckHook,
@@ -26,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
   version = "0.35.7";
 
+  strictDeps = true;
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -89,7 +93,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ geos ];
+  buildInputs = [
+    aws-lc
+    geos
+    sqlite
+    zstd
+  ];
 
   cargoBuildFlags = [
     "--bin"
