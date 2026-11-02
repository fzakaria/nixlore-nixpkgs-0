From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monocle: use system aws-lc sqlite zstd
Date: Mon, 02 Nov 2026 15:18:14 +0000
Message-ID: <582278.patch.c034b24bbbcb@nixpkgs.nixlore.dev>
In-Reply-To: <582278@nixpkgs.nixlore.dev>
References: <582278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582278/commits/c034b24bbbcbc840e0c33f9d675f8864a619a9a6
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #570938 #570940 #570944
---
 pkgs/by-name/mo/monocle/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 4287d61f4cce..17f424876bb0 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -2,6 +2,10 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  sqlite,
+  zstd,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   nix-update-script,
@@ -20,6 +24,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ph4z6XLFp8cO8FANFeDmoqaPfPQr5N4g3/Lwr3UrWL4=";
 
+  env = {
+    AWS_LC_SYS_USE_SYSTEM = true;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # require internet access
@@ -34,6 +54,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "lens::search::tests::test_pagination_logic"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
