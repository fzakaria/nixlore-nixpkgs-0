From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishnet: use system zstd to fix build
Date: Mon, 09 Nov 2026 03:20:47 +0000
Message-ID: <585246.patch.5e93a761af34@nixpkgs.nixlore.dev>
In-Reply-To: <585246@nixpkgs.nixlore.dev>
References: <585246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585246/commits/5e93a761af34ed9b0d0d64f1b9309a608150033b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to a830510299f64d60b826ae9050eaaff01d70ee60

Failed in Hydra: https://hydra.nixos.org/build/352580952
---
 pkgs/by-name/fi/fishnet/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
index 638c9ba28a77..f8f10b313b11 100644
--- a/pkgs/by-name/fi/fishnet/package.nix
+++ b/pkgs/by-name/fi/fishnet/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   fetchurl,
+  pkg-config,
+  zstd,
   versionCheckHook,
   writeShellApplication,
   curl,
@@ -39,6 +41,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-S3mgeYujRLvEoJYLG8Np1f1JYuftF3lZlptG33QqbNM=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
