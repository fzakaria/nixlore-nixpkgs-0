From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] viceroy: use system zstd
Date: Tue, 20 Oct 2026 17:28:37 +0000
Message-ID: <576484.patch.eb529f5627d6@nixpkgs.nixlore.dev>
In-Reply-To: <576484@nixpkgs.nixlore.dev>
References: <576484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576484/commits/eb529f5627d68cb28b84878663c123bff21c196e
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/570944
---
 pkgs/by-name/vi/viceroy/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
index aaa95a84599c..33f334c66849 100644
--- a/pkgs/by-name/vi/viceroy/package.nix
+++ b/pkgs/by-name/vi/viceroy/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,6 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '#![cfg_attr(not(debug_assertions), deny(warnings))]' ""
   '';
 
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   cargoTestFlags = [
     "--package"
     "viceroy-lib"
