From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: de-vendor libssh2
Date: Mon, 14 Sep 2026 19:39:35 +0000
Message-ID: <563308.patch.c5a3b4fb26ac@nixpkgs.nixlore.dev>
In-Reply-To: <563308@nixpkgs.nixlore.dev>
References: <563308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563308/commits/c5a3b4fb26ace55d6ef07543f7ebe516b04042b5
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index ba2ccf797c50..9e00367bd95f 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   pkg-config,
   curl,
+  libssh2,
   openssl,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -38,6 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-rCK7FyAUIjUq6dxEw9YBaGm29xYvlYjX0b1xHU03XVU=";
 
+  env.LIBSSH2_SYS_USE_PKG_CONFIG = 1;
   env.OPENSSL_NO_VENDOR = 1;
 
   nativeBuildInputs = [
@@ -48,6 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     curl
+    libssh2
     openssl
   ];
 
