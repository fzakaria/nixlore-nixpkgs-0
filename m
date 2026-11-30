From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scx.rustscheds: prevent clang-wrapper noise, cleanup
Date: Mon, 30 Nov 2026 01:43:03 +0000
Message-ID: <595321.patch.037b98407357@nixpkgs.nixlore.dev>
In-Reply-To: <595321@nixpkgs.nixlore.dev>
References: <595321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595321/commits/037b98407357894bb75623938c0f125492f79f7a
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index a2b1c314d337..32f3d86bfb70 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -9,7 +9,6 @@
   installShellFiles,
   elfutils,
   zlib,
-  zstd,
   fetchFromGitHub,
   fetchpatch2,
   protobuf,
@@ -73,25 +72,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     elfutils
     zlib
-    zstd
     openssl
   ];
 
   env = {
-    BPF_CLANG = lib.getExe llvmPackages.clang;
-    RUSTFLAGS = lib.concatStringsSep " " [
-      "-C relocation-model=pic"
-      "-C link-args=-lelf"
-      "-C link-args=-lz"
-      "-C link-args=-lzstd"
-    ];
+    BPF_CLANG = lib.getExe llvmPackages.clang-unwrapped;
+    # fatal error: 'errno.h' file not found
+    BPF_EXTRA_CFLAGS_PRE_INCL = "-idirafter ${lib.getInclude stdenv.cc.libc}/include";
     EXPECTED_SCHEDULERS = lib.concatStringsSep " " finalAttrs.passthru.schedulers;
   };
 
-  hardeningDisable = [
-    "zerocallusedregs"
-  ];
-
   # most of the tests rely on system CPU topology info,
   # which is not available in the sandbox
   doCheck = false;
