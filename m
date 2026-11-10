From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: fix hydra buildfailure from issue #585359
Date: Tue, 10 Nov 2026 20:22:00 +0000
Message-ID: <585457.rc4530067013@nixpkgs.nixlore.dev>
In-Reply-To: <585457.rc4525037763@nixpkgs.nixlore.dev>
References: <585457@nixpkgs.nixlore.dev> <585457.rc4525037763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585457#discussion_r4530067013
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
> @@ -29,11 +30,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    checkInputs = [ cacert ];
>  
> -  env.OPENSSL_NO_VENDOR = true;
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    RUSTONIG_SYSTEM_LIBONIG = true;
> +  };

It actually is in a hook, and was introduced in #537108 https://github.com/NixOS/nixpkgs/blob/7cbbda6fd6034a1fa2bbb57fcbc25c48f531bd6e/pkgs/build-support/rust/hooks/cargo-setup-hook.sh#L94
