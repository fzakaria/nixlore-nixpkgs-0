From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hacksguard: fix build with system jemalloc
Date: Tue, 10 Nov 2026 01:15:24 +0000
Message-ID: <585830.patch.d0ab84cd6296@nixpkgs.nixlore.dev>
In-Reply-To: <585830@nixpkgs.nixlore.dev>
References: <585830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585830/commits/d0ab84cd6296e4b7fb3c828c521fcf86fee7825f
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add rust-jemalloc-sys to buildInputs on Linux, where tikv-jemallocator is a dependency.
---
 pkgs/by-name/ha/hacksguard/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ha/hacksguard/package.nix b/pkgs/by-name/ha/hacksguard/package.nix
index 06b11fa8d32e..653601cd94a3 100644
--- a/pkgs/by-name/ha/hacksguard/package.nix
+++ b/pkgs/by-name/ha/hacksguard/package.nix
@@ -3,7 +3,9 @@
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
+  rust-jemalloc-sys,
   rustPlatform,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -24,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ rust-jemalloc-sys ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
