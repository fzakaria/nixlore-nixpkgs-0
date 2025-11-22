From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] replibyte: fix build failure due to undefined __rust_probestack
Date: Sat, 22 Nov 2025 15:32:02 +0000
Message-ID: <464027.patch.95d3d5a522a3@nixpkgs.nixlore.dev>
In-Reply-To: <464027@nixpkgs.nixlore.dev>
References: <464027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464027/commits/95d3d5a522a3a00d6d383da711af91040a56371c
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasmer 2.x contains assembly that references __rust_probestack from compiler_builtins.
---
 pkgs/by-name/re/replibyte/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/replibyte/package.nix b/pkgs/by-name/re/replibyte/package.nix
index 368cb0ed0ee0..bfda85cc1a59 100644
--- a/pkgs/by-name/re/replibyte/package.nix
+++ b/pkgs/by-name/re/replibyte/package.nix
@@ -27,6 +27,10 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ openssl ];
 
+  # Fix undefined reference to `__rust_probestack` from wasmer_vm.
+  # Define it as a no-op since it's only needed for stack overflow detection.
+  env.RUSTFLAGS = "-C link-arg=-Wl,--defsym,__rust_probestack=0";
+
   cargoBuildFlags = [ "--all-features" ];
 
   doCheck = false; # requires multiple dbs to be installed
