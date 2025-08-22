From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Fri, 22 Aug 2025 02:29:40 +0000
Message-ID: <435633.rc2292553161@nixpkgs.nixlore.dev>
In-Reply-To: <435633.patch.f89b85d6d00c@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev> <435633.patch.f89b85d6d00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#discussion_r2292553161
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
> @@ -239,6 +248,7 @@ buildBazelPackage rec {
>      "--linkopt=-Wl,-z,noexecstack"
>      "--config=gcc"
>      "--verbose_failures"
> +    "--incompatible_enable_cc_toolchain_resolution=true"

@lukegb just me trying to learn here:

So it's basically this one-line change (and line 105 using rustc.unwrapped as the stdlib) that was the "solution" to my post 😆 ?

And `--incompatible_enable_cc_toolchain_resolution=true` is a bazel flag updated in https://github.com/bazelbuild/bazel/issues/7260 which helps discover the proper C++ toolchain to use?

Not sure why this would fix wasmtime which is rust? So maybe line 105 is the fix for wasmtime stuff and this flag is necessary for building Envoy with the wasm support?
