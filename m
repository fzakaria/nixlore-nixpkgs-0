From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bpf-linker: run tests
Date: Tue, 26 Aug 2025 15:40:52 +0000
Message-ID: <437159.patch.751ca4050af6@nixpkgs.nixlore.dev>
In-Reply-To: <437159@nixpkgs.nixlore.dev>
References: <437159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437159/commits/751ca4050af6445a90ad7d201cbd312826f241f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpf-linker/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
index d1e13578a833..1dad9e62a5fb 100644
--- a/pkgs/by-name/bp/bpf-linker/package.nix
+++ b/pkgs/by-name/bp/bpf-linker/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  btfdump,
   rustc,
   zlib,
   libxml2,
@@ -31,9 +32,10 @@ rustPlatform.buildRustPackage rec {
     libxml2
   ];
 
-  # fails with: couldn't find crate `core` with expected target triple bpfel-unknown-none
-  # rust-src and `-Z build-std=core` are required to properly run the tests
-  doCheck = false;
+  nativeCheckInputs = [
+    btfdump
+    rustc.llvmPackages.clang.cc
+  ];
 
   meta = {
     description = "Simple BPF static linker";
