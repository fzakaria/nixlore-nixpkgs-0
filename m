From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Fri, 09 Oct 2026 15:46:26 +0000
Message-ID: <537108.rc4231930237@nixpkgs.nixlore.dev>
In-Reply-To: <537108.rc4221402046@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev> <537108.rc4221402046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#discussion_r4231930237
X-GitHub-Login: RossSmyth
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

Yeah it is quite unfortunate that Cargo doesn't really do anything for system-provided libraries. Hopefully more crates move towards using system-deps as that is the most sane framework so far.
