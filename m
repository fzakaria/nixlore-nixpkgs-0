From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: don't propagate binaries for C API & library
Date: Sat, 30 Aug 2025 16:11:45 +0000
Message-ID: <438391.c3239373008@nixpkgs.nixlore.dev>
In-Reply-To: <438391@nixpkgs.nixlore.dev>
References: <438391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438391#issuecomment-3239373008
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just realized that if we turned building the static library into an opt-in, we could get rid of another 117M:
NAR Size: 31.58 MiB | Closure Size: 72.6 MiB | Added Size: 72.6 MiB

The reason I'm obsessing about this a bit is that #394870 would ask people to pull `wasmtime.dev` into their tree-sitter and thus neovim closure. I'd wager that the smaller that is, the higher the chances people will be okay with that being the default.

```patch
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -6,6 +6,7 @@
   cmake,
   versionCheckHook,
   nix-update-script,
+  enableStatic ? stdenv.hostPlatform.isStatic,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasmtime";
@@ -63,6 +64,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # https://github.com/rust-lang/cargo/issues/9661
       cp -r target/${cargoShortTarget}/release/build/wasmtime-c-api-impl-*/out/include $dev/include
     ''
+    + lib.optionalString (!enableStatic) ''
+      rm $dev/lib/*.a
+    ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool -id \
         $dev/lib/libwasmtime.dylib \
```

There's some prior art for removing the static libraries like that in tree-sitter itself:
https://github.com/NixOS/nixpkgs/blob/da5efcc217cc91cca46c3769cac27cb62a0a4807/pkgs/development/tools/parsing/tree-sitter/default.nix#L210-L214
