From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundry: fix build with system aws-lc, zstd, sqlite and jemalloc
Date: Thu, 12 Nov 2026 11:57:52 +0000
Message-ID: <587157.patch.b270698f9996@nixpkgs.nixlore.dev>
In-Reply-To: <587157@nixpkgs.nixlore.dev>
References: <587157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587157/commits/b270698f9996ae585420a4cfe1f53f63554691b6
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo setup hook now makes aws-lc-sys, zstd-sys, libsqlite3-sys
and tikv-jemalloc-sys link against system libraries instead of
building the vendored copies (#537108), so provide them as build
inputs. foundry does not enable jemalloc's unprefixed feature, so use
the prefixed rust-jemalloc-sys.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fo/foundry/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 9f4b4fc8687f..37b83d4bde2a 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -1,14 +1,18 @@
 {
   lib,
   stdenv,
+  aws-lc,
   darwin,
   fetchFromGitHub,
   libusb1,
   nix-update-script,
   perl,
   pkg-config,
+  rust-jemalloc-sys,
   rustPlatform,
+  sqlite,
   versionCheckHook,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,7 +38,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libusb1 ];
+  buildInputs = [
+    aws-lc
+    rust-jemalloc-sys
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libusb1 ];
 
   # Tests are run upstream, and many perform I/O
   # incompatible with the nix build sandbox.
