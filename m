From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: fix 1.98.0 build on darwin
Date: Thu, 27 Aug 2026 07:52:27 +0000
Message-ID: <556949.patch.5b4742e82305@nixpkgs.nixlore.dev>
In-Reply-To: <556949@nixpkgs.nixlore.dev>
References: <556949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556949/commits/5b4742e823054dbfa66d3cc5ac67d6048eb12b48
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.98.0 the darwin tarball links LLVM dynamically and ships an unversioned
libLLVM.dylib (rust-lang/rust#157205).
This shadows our nixpkgs-built libLLVM.dylib when we run our own toolchain,
leading to missing symbols.
Rename the dylib that upstream ships to avoid the shadowing, similar to what
upstream already does for linux.
---
 pkgs/development/compilers/rust/binary.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 82643f4a6f41..5dc36c54d3fb 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -65,6 +65,21 @@ rec {
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool -change "/usr/lib/libcurl.4.dylib" \
       "${lib.getLib curl}/lib/libcurl.4.dylib" "$out/bin/cargo"
+
+      # Since 1.98.0 the darwin tarball links LLVM dynamically and ships an
+      # unversioned libLLVM.dylib (rust-lang/rust#157205).
+      # This shadows our nixpkgs-built libLLVM.dylib when we run our own
+      # toolchain, leading to missing symbols.
+      # Rename the dylib that upstream ships to avoid the shadowing, similar
+      # to what upstream already does for linux.
+      if [ -e "$out/lib/libLLVM.dylib" ]; then
+        versioned=libLLVM-rust-bootstrap-${version}.dylib
+        mv "$out/lib/libLLVM.dylib" "$out/lib/$versioned"
+        install_name_tool -id "@rpath/$versioned" "$out/lib/$versioned"
+        find "$out/bin" "$out/lib" -type f \( -perm -0100 -o -name '*.dylib' \) \
+          -exec install_name_tool -change "@rpath/libLLVM.dylib" \
+          "@rpath/$versioned" {} \;
+      fi
     '';
 
     # The strip tool in cctools 973.0.1 and up appears to break rlibs in the
