From: "Vova Kryachko" <v.kryachko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: fix firecracker static build.
Date: Mon, 10 Nov 2025 15:12:58 +0000
Message-ID: <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
In-Reply-To: <460374@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374/commits/e589bb3c32b8ffd1932160aa8d9742b74e6f615c
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's important to use static firecracker to have support for seccomp rules.

Default `pkgs.firecracker` does not have seccomp enabled due to this warning at build time:

```
No default seccomp policy for target: x86_64-unknown-linux-gnu
Defaulting to `resources/seccomp/unimplemented.json`.
```
---
 pkgs/by-name/fi/firecracker/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index c90b73fef745..18b637f8fec1 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -30,12 +30,20 @@ rustPlatform.buildRustPackage rec {
   #   inlined from 'OPENSSL_memcpy' at aws-lc/crypto/asn1/../internal.h
   #   inlined from 'aws_lc_0_22_0_i2c_ASN1_BIT_STRING' at aws-lc/crypto/asn1/a_bitstr.c
   # glibc/.../string_fortified.h: error: '__builtin_memcpy' specified bound exceeds maximum object size [-Werror=stringop-overflow=]
+  #
+  # For cpu-template-helper: patch build.rs to use stdenv's cc which ensures the correct compiler is used across all stdenv's.
+  #
+  # For seccompiler: fix hardcoded /usr/local/lib path to libseccomp.lib, this makes sure rustc can find seccomp across stdenv's(including pkgsStatic).
   postPatch = ''
     substituteInPlace $cargoDepsCopy/aws-lc-sys-*/aws-lc/crypto/asn1/a_bitstr.c \
       --replace-warn '(len > INT_MAX - 1)' '(len < 0 || len > INT_MAX - 1)'
-  '';
 
-  buildInputs = [ libseccomp ];
+    substituteInPlace src/cpu-template-helper/build.rs \
+      --replace-warn '"gcc"' "\"$CC\""
+
+    substituteInPlace src/seccompiler/build.rs \
+      --replace-warn "/usr/local/lib" "${lib.getLib libseccomp}/lib"
+  '';
 
   nativeBuildInputs = [
     cmake
