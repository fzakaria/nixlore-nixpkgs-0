From: "seeker" <gmx472@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfer: fix build with system zstd
Date: Mon, 09 Nov 2026 07:32:30 +0000
Message-ID: <585294.patch.42281bd73209@nixpkgs.nixlore.dev>
In-Reply-To: <585294@nixpkgs.nixlore.dev>
References: <585294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585294/commits/42281bd73209f69b257f77e07a62fa7f7091978e
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cargo setup hook now asks zstd-sys to use the system library.
Provide zstd and make pkg-config available on all supported platforms
so the build script can discover it.

Related to https://github.com/NixOS/nixpkgs/issues/570944

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/su/surfer/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
index 5d06f57f0bf7..6831632d144d 100644
--- a/pkgs/by-name/su/surfer/package.nix
+++ b/pkgs/by-name/su/surfer/package.nix
@@ -14,6 +14,7 @@
   stdenv,
   makeWrapper,
   zenity,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfer";
@@ -27,13 +28,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
     makeWrapper
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     openssl
     (lib.getLib stdenv.cc.cc)
   ];
