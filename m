From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rust: 1.97.1 -> 1.98.0"
Date: Wed, 26 Aug 2026 15:58:12 +0000
Message-ID: <556706.c5427739242@nixpkgs.nixlore.dev>
In-Reply-To: <556706@nixpkgs.nixlore.dev>
References: <556706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556706#issuecomment-5427739242
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is https://github.com/rust-lang/rust/pull/157205, which introduced libLLVM.dylib into the release tarball, which then shadows our nixpkgs-built `libLLVM.dylib` that's in the nix store when we run our own toolchain. 

This patch seems to fix the issue for me by renaming theirs, similar to what they do themselves for linux:

```patch
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 82643f4a6f41..37d05a550f88 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -65,6 +65,21 @@ rec {
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool -change "/usr/lib/libcurl.4.dylib" \
       "${lib.getLib curl}/lib/libcurl.4.dylib" "$out/bin/cargo"
+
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

```

I think some subtle stuff about the apple-provided LLVM toolchain makes this not an issue in upstream CI.
