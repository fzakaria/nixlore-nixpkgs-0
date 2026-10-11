From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sun, 11 Oct 2026 15:57:53 +0000
Message-ID: <572638.rc4242208571@nixpkgs.nixlore.dev>
In-Reply-To: <572638.patch.c5efe1ac56b3@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev> <572638.patch.c5efe1ac56b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#discussion_r4242208571
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -221,14 +256,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ''
> +  # supply the nix paths for the Wasi SDK & `wasm-opt`: https://tree-sitter.github.io/tree-sitter/6-contributing.html#wasm-stdlib
> +  # lld is required for the linker phase in `tree-sitter build --wasm`
>    + lib.optionalString wasmSupport ''
>      cmake --install $cmakeBuildDir
> +    wrapProgram $out/bin/tree-sitter \
> +      --set TREE_SITTER_BINARYEN_PATH "${binaryen}" \
> +      --set TREE_SITTER_WASI_SDK_PATH "${wasiSdk}" \

When `wasmSupport = true`, these `--set` arguments overwrite `TREE_SITTER_WASI_SDK_PATH` and `TREE_SITTER_BINARYEN_PATH` even when the caller explicitly supplies them. Upstream [uses those variables to select the compiler and optimizer](https://github.com/tree-sitter/tree-sitter/blob/10eb5ac119eec9cb4267a8e035066473983f5f3a/crates/loader/src/loader.rs#L1615-L1638), so a caller's selected toolchain is silently replaced by the packaged one. Could we keep the packaged paths as defaults?

```suggestion
      --set-default TREE_SITTER_BINARYEN_PATH "${binaryen}" \
      --set-default TREE_SITTER_WASI_SDK_PATH "${wasiSdk}" \
```
