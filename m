From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold-unwrapped: add missing `zstd` depend
Date: Sat, 17 Oct 2026 14:27:03 +0000
Message-ID: <575283.patch.f05d1ce2b21d@nixpkgs.nixlore.dev>
In-Reply-To: <575283@nixpkgs.nixlore.dev>
References: <575283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575283/commits/f05d1ce2b21d10703bc1972dbb45481c4b66dc9b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `staging` as:

> Can't probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 2f40abfac444..b9e3328bc1ef 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -7,9 +7,11 @@
   lib,
   mold,
   nix-update-script,
+  pkg-config,
   runCommandCC,
   rustPlatform,
   stdenv,
+  zstd,
   useMoldLinker,
   versionCheckHook,
 }:
@@ -27,6 +29,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-DgCFmTz+qulwXu1Oax8gBnc/6HIT6TlY8+xzBRGFvu0=";
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zstd ];
+
   # Upstream integration tests are way to finicky to keep around. Our internal
   # linking tests should suffice.
   doCheck = false;
