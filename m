From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxyromon: add aws-lc, sqlite and zstd build inputs
Date: Sun, 08 Nov 2026 23:10:03 +0000
Message-ID: <585170.patch.ae54659fe796@nixpkgs.nixlore.dev>
In-Reply-To: <585170@nixpkgs.nixlore.dev>
References: <585170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585170/commits/ae54659fe796ff9303521f5dd8a84111e19f2799
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxyromon/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ox/oxyromon/package.nix b/pkgs/by-name/ox/oxyromon/package.nix
index 73396eaa3f07..42fb8fbbcb2c 100644
--- a/pkgs/by-name/ox/oxyromon/package.nix
+++ b/pkgs/by-name/ox/oxyromon/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  aws-lc,
   bchunk,
   cdrkit,
   ctrtool,
@@ -13,9 +14,11 @@
   p7zip,
   pkg-config,
   rustPlatform,
+  sqlite,
   versionCheckHook,
   wiimms-iso-tools,
   xdelta,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
   cargoHash = "sha256-P86umWTojzUzGyuVEz7qtZw5BUI2WxJBYdIFF5kr03Q=";
 
   # Requires internet access
