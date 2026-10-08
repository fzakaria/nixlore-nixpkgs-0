From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Thu, 08 Oct 2026 19:02:55 +0000
Message-ID: <537108.rc4223022462@nixpkgs.nixlore.dev>
In-Reply-To: <537108.rc4221402046@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev> <537108.rc4221402046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#discussion_r4223022462
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -86,6 +86,67 @@ cargoSetupPostPatchHook() {
> [...]
> +
> +  # https://github.com/rust-openssl/rust-openssl/blob/b46d5ec06144795e8f9e118c44bebd392956917a/openssl-sys/build/main.rs#L53
> +  export OPENSSL_NO_VENDOR="1"
> +
> +  # 1 = Links statically to the vendored one
> +  # 0 = Use pkg-config
> +  # https://github.com/rust-lang/libz-sys/blob/2ce3271849d85329b668e0bac9f21427ecf8aef9/build.rs#L256
> +  export LIBZ_SYS_STATIC="0"

https://docs.rs/pkg-config/latest/pkg_config/#linking

https://github.com/rust-lang/pkg-config-rs/blob/a8852cc148f8f7d504bf3a62444c298dcd3637f0/src/lib.rs#L778-L791

Would this entail pulling in `Requires.private` because it would always pass `--static` to pkg-config?
