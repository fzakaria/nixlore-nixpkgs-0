From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: use system aws-lc
Date: Sun, 08 Nov 2026 12:11:32 +0000
Message-ID: <584921.patch.eeae8a6c12ee@nixpkgs.nixlore.dev>
In-Reply-To: <584921@nixpkgs.nixlore.dev>
References: <584921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584921/commits/eeae8a6c12eee4f0fcbc51db7f1d61087bce79da
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zizmor/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 20a2ef7e0c67..99a76b909dc9 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  aws-lc,
   rust-jemalloc-sys,
   installShellFiles,
   nix-update-script,
+  pkg-config,
   rustPlatform,
   versionCheckHook,
 }:
@@ -23,10 +25,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-b7tcTvECEFb1fBVSo6y+NL4YognKuOBjAVMIyrCXZGQ=";
 
   buildInputs = [
+    aws-lc
     rust-jemalloc-sys
   ];
 
-  nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     installShellFiles
   ];
 
