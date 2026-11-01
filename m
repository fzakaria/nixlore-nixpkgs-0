From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] greptimedb: use system deps
Date: Sun, 01 Nov 2026 15:25:20 +0000
Message-ID: <581804.patch.30676b2023fc@nixpkgs.nixlore.dev>
In-Reply-To: <581804@nixpkgs.nixlore.dev>
References: <581804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581804/commits/30676b2023fc9fcabe59877d6e9bf2f4b74e5929
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/gr/greptimedb/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
index d5a8e95532b6..b023d0a5cf31 100644
--- a/pkgs/by-name/gr/greptimedb/package.nix
+++ b/pkgs/by-name/gr/greptimedb/package.nix
@@ -2,10 +2,14 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  cmake,
+  aws-lc,
   pkg-config,
   protobuf,
   zlib,
+  zstd,
+  libgit2,
+  oniguruma,
+  rust-jemalloc-sys-unprefixed,
   nix-update-script,
   versionCheckHook,
 }:
@@ -42,16 +46,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    cmake
     pkg-config
     protobuf
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ zlib ];
-
-  # cmake is here only to build the vendored C sources of aws-lc-sys
-  dontUseCmakeConfigure = true;
+  buildInputs = [
+    zlib
+    aws-lc
+    zstd
+    libgit2
+    oniguruma
+    rust-jemalloc-sys-unprefixed
+  ];
 
   env = {
     # Installed binaries are stripped during fixup, so delete.
