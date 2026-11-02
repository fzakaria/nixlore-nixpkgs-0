From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/55] cargo-dist: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:06 +0000
Message-ID: <582104.patch.1ff40ab5e444@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/1ff40ab5e44454627242673250d96441966ec642
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-dist/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-dist/package.nix b/pkgs/by-name/ca/cargo-dist/package.nix
index b5b6934b446c..8d0840b35c12 100644
--- a/pkgs/by-name/ca/cargo-dist/package.nix
+++ b/pkgs/by-name/ca/cargo-dist/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-g5g6sOxHZCB8unb1+AD0r2c8M2zGAl0tf5y5R06OJ+o=";
 
   nativeBuildInputs = [
+    cacert
     pkg-config
   ];
 
@@ -41,10 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  };
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
   # remove tests that require internet access
   postPatch = ''
