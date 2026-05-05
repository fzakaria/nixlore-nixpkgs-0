From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devenv: 2.0.6 -> 2.1.0
Date: Tue, 05 May 2026 16:38:58 +0000
Message-ID: <516939.patch.f962f9d44611@nixpkgs.nixlore.dev>
In-Reply-To: <516939@nixpkgs.nixlore.dev>
References: <516939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516939/commits/f962f9d446110b36d617402641005542df1a011a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps devenv and its bundled cachix/nix fork (devenv-2.32 ->
devenv-2.34, picking up the lowdown 3.0 fix upstream so the local
patch can be dropped). Drops the now-stale Cargo.toml version
postPatch since v2.1 ships matching workspace metadata. Adds
libghostty-vt to buildInputs: devenv 2.1's new libghostty-vt-sys
crate is built with `default-features = false, features =
["pkg-config"]`, so providing it via pkg-config keeps the build
sandboxed instead of falling back to a build-time git clone.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/de/devenv/package.nix | 42 +++++++++---------------------
 1 file changed, 13 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 7611f1780f6d..8fd35ea86969 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
-  applyPatches,
   gitMinimal,
   makeBinaryWrapper,
   installShellFiles,
@@ -18,6 +16,7 @@
   pkg-config,
   glibcLocalesUtf8,
   boehmgc,
+  libghostty-vt,
   llvmPackages,
   nixd,
   bash,
@@ -25,27 +24,16 @@
 }:
 
 let
-  version = "2.0.6";
-  devenvNixVersion = "2.32";
-  devenvNixRev = "e127c1c94cefe02d8ca4cca79ef66be4c527510e";
+  version = "2.1.0";
+  devenvNixVersion = "2.34";
+  devenvNixRev = "42d4b7de21c15f28c568410f4383fa06a8458a40";
 
-  devenvNixSrc = applyPatches {
+  devenvNixSrc = fetchFromGitHub {
     name = "devenv-nix-${devenvNixVersion}-source";
-    src = fetchFromGitHub {
-      owner = "cachix";
-      repo = "nix";
-      rev = devenvNixRev;
-      hash = "sha256-MRNVInSmvhKIg3y0UdogQJXe+omvKijGszFtYpd5r9k=";
-    };
-    patches = [
-      # Lowdown 3.0 compatibility; devenv's nix fork (2.32-based) predates
-      # the upstream fix.
-      (fetchpatch {
-        name = "nix-lowdown-3.0-support.patch";
-        url = "https://github.com/NixOS/nix/commit/472c35c561bd9e8db1465e0677f1efe2cb88c568.patch";
-        hash = "sha256-ZCQgI/euBN8t9rgdCsGRgrcEWG3T5MUc+bQc4tIcHuI=";
-      })
-    ];
+    owner = "cachix";
+    repo = "nix";
+    rev = devenvNixRev;
+    hash = "sha256-g2KEBuHpc3a56c+jPcg0+w6LSuIj6f+zzdztLCOyIhc=";
   };
 
   nix_components = (nixVersions.nixComponents_git.overrideSource devenvNixSrc).overrideScope (
@@ -61,16 +49,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "cachix";
     repo = "devenv";
-    tag = "v${version}";
-    hash = "sha256-i1G6n/7Z5fO9RhplzXQSTiLyh1Cs0GhoCoEStFLARtA=";
+    tag = "v2.1";
+    hash = "sha256-U7rb9FufadyCBLLsxVY6AJfy6TN24+uwaBBh8JVOP8s=";
   };
 
-  cargoHash = "sha256-p5kI7HlG6RVxCCEb/J0L2gh36jkm/atAV98ny3h4vqo=";
-
-  # Upstream tagged v2.0.6 with Cargo.toml already bumped to 2.0.7
-  postPatch = ''
-    substituteInPlace Cargo.toml --replace-fail 'version = "2.0.7"' 'version = "${version}"'
-  '';
+  cargoHash = "sha256-aONHe6r+lvXC45y6QeJ/tnVSHAYhy2IGuGWCrz+KVWc=";
 
   env = {
     RUSTFLAGS = "--cfg tracing_unstable";
@@ -97,6 +80,7 @@ rustPlatform.buildRustPackage {
     openssl
     sqlite
     dbus
+    libghostty-vt
     llvmPackages.clang-unwrapped
     nix_components.nix-expr-c
     nix_components.nix-store-c
