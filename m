From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightningcss: fix darwin build with system jemalloc
Date: Thu, 26 Nov 2026 20:46:23 +0000
Message-ID: <593834.patch.41a42e4cfe2c@nixpkgs.nixlore.dev>
In-Reply-To: <593834@nixpkgs.nixlore.dev>
References: <593834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593834/commits/41a42e4cfe2c783819d6d6bf5e9e6bebe2616a8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f19d674a6c31e25d61e19ff2d116de8a07af4023)
---
 pkgs/by-name/li/lightningcss/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/lightningcss/package.nix b/pkgs/by-name/li/lightningcss/package.nix
index a06ae76353c9..f64cca071269 100644
--- a/pkgs/by-name/li/lightningcss/package.nix
+++ b/pkgs/by-name/li/lightningcss/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
+  jemalloc,
   fetchFromGitHub,
   nix-update-script,
 }:
@@ -39,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--lib"
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # jemalloc-sys 0.3.2 expects unprefixed symbols when JEMALLOC_OVERRIDE is set,
+    # so use jemalloc (unprefixed on darwin) instead of the _rjem_-prefixed rust-jemalloc-sys
+    JEMALLOC_OVERRIDE = "${lib.getLib jemalloc}/lib/libjemalloc${stdenv.hostPlatform.extensions.sharedLibrary}";
+  };
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
