From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replibyte: fix `aarch64-darwin` build
Date: Mon, 31 Aug 2026 07:53:36 +0000
Message-ID: <558284.patch.a906f9e6860c@nixpkgs.nixlore.dev>
In-Reply-To: <558284@nixpkgs.nixlore.dev>
References: <558284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558284/commits/a906f9e6860c798e690722f08182e1c071dcc278
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* both `--defsym` and `__rust_probestack=0` are unknown/invalid options
  during link on darwin systems using clang

Resolves: #558280
---
 pkgs/by-name/re/replibyte/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/replibyte/package.nix b/pkgs/by-name/re/replibyte/package.nix
index ac985daae032..124dd6fdb1c6 100644
--- a/pkgs/by-name/re/replibyte/package.nix
+++ b/pkgs/by-name/re/replibyte/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -29,7 +30,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Fix undefined reference to `__rust_probestack` from wasmer_vm.
   # Define it as a no-op since it's only needed for stack overflow detection.
-  env.RUSTFLAGS = "-C link-arg=-Wl,--defsym,__rust_probestack=0";
+  env.RUSTFLAGS =
+    let
+      linkArgs = [
+        "-Wl"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        "--defsym"
+        "__rust_probestack=0"
+      ];
+    in
+    "-C link-arg=${builtins.concatStringsSep "," linkArgs}";
 
   cargoBuildFlags = [ "--all-features" ];
 
