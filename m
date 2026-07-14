From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: fix build with LLVM 21
Date: Tue, 14 Jul 2026 18:49:41 +0000
Message-ID: <541607.rc3581782768@nixpkgs.nixlore.dev>
In-Reply-To: <541607.rc3581441408@nixpkgs.nixlore.dev>
References: <541607@nixpkgs.nixlore.dev> <541607.rc3581441408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541607#discussion_r3581782768
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -34,6 +34,7 @@
>  
>  let
>    inherit (stdenv) hostPlatform;
> +  rustc = rustPlatform.callPackage ({ rustc }: rustc) { };

This obtains the `rustc` bound to the supplied `rustPlatform`, i.e. the compiler that `rustPlatform.buildRustPackage` actually uses. Taking the top-level `rustc` as a separate package argument can become inconsistent when `mistral-rs` is overridden with a custom Rust platform. `rustPlatform.rust.rustc` points to the same scoped compiler, but is deprecated; scoped `callPackage` retrieves it without using that alias or producing a warning.

I can use the top-level `rustc` instead if supporting `rustPlatform` overrides is not considered necessary here.
