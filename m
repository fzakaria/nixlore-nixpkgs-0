From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darklua: fix build
Date: Tue, 10 Nov 2026 00:58:40 +0000
Message-ID: <585820.patch.b4039106e21a@nixpkgs.nixlore.dev>
In-Reply-To: <585820@nixpkgs.nixlore.dev>
References: <585820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585820/commits/b4039106e21a9794ab2dab881f7a10663533332b
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now need to include zstd by default.

Part of 26.11 ZHF (#584347)
---
 pkgs/by-name/da/darklua/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/da/darklua/package.nix b/pkgs/by-name/da/darklua/package.nix
index 2b3bf483348e..a80ff6bdf4a1 100644
--- a/pkgs/by-name/da/darklua/package.nix
+++ b/pkgs/by-name/da/darklua/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -15,6 +17,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-PEYQRUjd7Kil4y12shnw4CbIy75SiJdnzl26s7LTM+8=";
   };
 
+  buildInputs = [
+    zstd
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   cargoHash = "sha256-ocjGev1T6Y6XxYZpO/tLH0U/Ge5uNGPa0xn2cvbF27A=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
