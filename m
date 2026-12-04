From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/darwin: allow broader libLLVM names in bootstrap tools
Date: Fri, 04 Dec 2026 21:26:34 +0000
Message-ID: <597670.patch.9511dbc2aeca@nixpkgs.nixlore.dev>
In-Reply-To: <597670@nixpkgs.nixlore.dev>
References: <597670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597670/commits/9511dbc2aeca955a70367f3fbe918880e21873d5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current llvm 21 installs like so:
```console
$ tree /nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/*.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLLVM-21.1.8.dylib -> libLLVM.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLLVM-21.dylib -> libLLVM.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLLVM.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libLTO.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/libRemarks.dylib
/nix/store/3sq6kxr497hxmb164jfxarqbhh2djmd8-llvm-21.1.8-lib/lib/LLVMgold.dylib
```

whereas llvm 23 installs like so:
```console
$ tree /nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/*.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM-23.1.5.dylib -> libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM-23.dylib -> libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLLVM.dylib -> libLLVM.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libLTO.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libRemarks.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/libRemarks.dylib -> libRemarks.23.1.dylib
/nix/store/5dn47ijb517q3q8dpjz9f3yylh3iy7i3-llvm-23.1.5-lib/lib/LLVMgold.dylib
```

thus, in order for the necessary files to be included in the bootstrap
tools, we expand from only copying libLLVM.dylib to libLLVM*.dylib, as
is done for libclang-cpp*.dylib and libc++*.dylib already. this fixes
`stdenvBootstrapTools.arm64-apple-darwin.test` on an llvm 23 stdenv.
---
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 5d49a50c4985..fe66a4c25958 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $out/lib/darwin
       cp -d ${getLib llvmPackages.compiler-rt}/lib/darwin/libclang_rt.{,profile_}osx.a  $out/lib/darwin
       cp -d ${getLib llvmPackages.compiler-rt}/lib/libclang_rt.{,profile_}osx.a $out/lib
-      cp -d ${getLib llvmPackages.llvm}/lib/libLLVM.dylib $out/lib
+      cp -d ${getLib llvmPackages.llvm}/lib/libLLVM*.dylib $out/lib
       cp -d ${getLib libffi}/lib/libffi*.dylib $out/lib
 
       cp -rd ${getDev llvmPackages.libcxx}/include/c++ $out/include
