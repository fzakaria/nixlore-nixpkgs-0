From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Wed, 22 Apr 2026 02:09:01 +0000
Message-ID: <500048.rc3121209092@nixpkgs.nixlore.dev>
In-Reply-To: <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3121209092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  env.RUSTFLAGS = "-C linker=wasm-ld";
> +
> +  # rquickjs-sys expects the dir structure from wasi-sdk
> +  # https://github.com/DelSkayn/rquickjs/blob/v0.11.0/sys/build.rs#L216-L230
> +  # TODO: revisit when https://github.com/DelSkayn/rquickjs/pull/648 is released and extism updated
> +  env.WASI_SDK = runCommand "wasi-sdk" { } ''
> +    mkdir -p $out/bin
> +    ln -s ${stdenv.cc}/bin/wasm32-unknown-wasi-clang $out/bin/clang

```suggestion
    ln -s ${lib.getExe' stdenv.cc "wasm32-unknown-wasi-clang"} $out/bin/clang
```
