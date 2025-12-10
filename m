From: "Geoffry Song" <goffrie@convex.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difftastic: add rust-jemalloc-sys to buildInputs
Date: Wed, 10 Dec 2025 06:39:02 +0000
Message-ID: <469512.patch.7daddb86fa1b@nixpkgs.nixlore.dev>
In-Reply-To: <469512@nixpkgs.nixlore.dev>
References: <469512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469512/commits/7daddb86fa1b4ed332321e9993ab3da37392bac9
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes jemalloc page size on aarch64.
---
 pkgs/by-name/di/difftastic/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index 9d40a1637f34..bfbfdd8c2207 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   versionCheckHook,
   nix-update-script,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-TTg5Cky1exlvJokIw1IFGbPq4eJe2xSAPsGgI7BU+Jw=";
 
+  buildInputs = [ rust-jemalloc-sys ];
+
   env = lib.optionalAttrs stdenv.hostPlatform.isStatic { RUSTFLAGS = "-C relocation-model=static"; };
 
   # skip flaky tests
