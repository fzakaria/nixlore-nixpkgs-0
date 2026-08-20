From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snouty: add work-around to hardcoded Debian cross toolchain name
Date: Thu, 20 Aug 2026 20:05:26 +0000
Message-ID: <540824.rc3824954305@nixpkgs.nixlore.dev>
In-Reply-To: <540824.rc3817692458@nixpkgs.nixlore.dev>
References: <540824@nixpkgs.nixlore.dev> <540824.rc3817692458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540824#discussion_r3824954305
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
> @@ -35,6 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    env.OPENSSL_NO_VENDOR = true;
>  
> +  postPatch = ''
> +    # upstream hardcodes a Debian cross toolchain name that doesn't exist in the Nix sandbox
> +    substituteInPlace .cargo/config.toml \
> +      --replace-fail 'linker = "aarch64-linux-gnu-gcc"' ""
> +  '';

Applied a slightly different version that I have seen on a few other packages.
