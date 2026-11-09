From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebook: use system libs
Date: Mon, 09 Nov 2026 16:41:16 +0000
Message-ID: <585562.patch.dcbf911a9db9@nixpkgs.nixlore.dev>
In-Reply-To: <585562@nixpkgs.nixlore.dev>
References: <585562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585562/commits/dcbf911a9db922d295acf3cd8f7e8dea85fc9391
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #585435
---
 pkgs/by-name/co/codebook/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
index 329347e5de1f..e4773590de06 100644
--- a/pkgs/by-name/co/codebook/package.nix
+++ b/pkgs/by-name/co/codebook/package.nix
@@ -4,6 +4,8 @@
   nix-update-script,
   rustPlatform,
   versionCheckHook,
+  aws-lc,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,6 +27,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
   # Integration tests require internet access for dictionaries
   doCheck = false;
 
