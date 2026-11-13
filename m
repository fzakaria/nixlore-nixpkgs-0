From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nail-parquet: fix build with system zstd
Date: Fri, 13 Nov 2026 14:39:12 +0000
Message-ID: <587711.patch.83a2a8e9ba1f@nixpkgs.nixlore.dev>
In-Reply-To: <587711@nixpkgs.nixlore.dev>
References: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711/commits/83a2a8e9ba1f53e7a2a8527e8ee39d15ca1782b3
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one.

Fix: add zstd to buildInputs and pkg-config to nativeBuildInputs on all platforms (zstd-sys is not Linux-only).

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/na/nail-parquet/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/na/nail-parquet/package.nix b/pkgs/by-name/na/nail-parquet/package.nix
index 3cfebd7c5af6..4fddf8412503 100644
--- a/pkgs/by-name/na/nail-parquet/package.nix
+++ b/pkgs/by-name/na/nail-parquet/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   pkg-config,
   openssl,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,13 +23,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-c4yuXCQAlwpDlKURwN51d3AI+m7cUNGRdgl29qgWIvA=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    openssl
-  ];
+  buildInputs = [ zstd ] ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
 
   passthru.tests = {
     version = testers.testVersion {
