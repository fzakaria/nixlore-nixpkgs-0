From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opentxl: include runtimeShellPackage in buildInputs
Date: Thu, 09 Apr 2026 04:04:05 +0000
Message-ID: <508172.patch.f56d8ab9f108@nixpkgs.nixlore.dev>
In-Reply-To: <508172@nixpkgs.nixlore.dev>
References: <508172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508172/commits/f56d8ab9f1086b3ee5f2f404e8c53b804195d02c
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for patchShebangs to find the right shell for runtime scripts.
---
 pkgs/by-name/op/opentxl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
index e26fb2167e8a..084179a97734 100644
--- a/pkgs/by-name/op/opentxl/package.nix
+++ b/pkgs/by-name/op/opentxl/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   fetchurl,
   nix-update-script,
+  runtimeShellPackage,
 }:
 let
   osOption =
@@ -20,6 +21,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentxl";
   version = "11.3.7";
+  strictDeps = true;
 
   # The code generation part of the upstream build system relies on an x86-only binary,
   # so the generated code is fetched from the GitHub release instead
@@ -28,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qIvxQqo1yCVJImjUvNNinzhoywVgaq9s0E+Ab+QStc0=";
   };
 
+  # Required for patchShebangs to find the right shell for runtime scripts.
+  # Optional check is to make sure that it is not added on platforms
+  # that can't run a POSIX shell (e.g. MinGW)
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform runtimeShellPackage) runtimeShellPackage;
+
   # Using -std=gnu89 to prevent errors that occur with default args
   env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-int-conversion";
 
