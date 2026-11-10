From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: fix hydra buildfailure from issue #585359
Date: Tue, 10 Nov 2026 18:08:37 +0000
Message-ID: <585457.rc4528657188@nixpkgs.nixlore.dev>
In-Reply-To: <585457.rc4525037763@nixpkgs.nixlore.dev>
References: <585457@nixpkgs.nixlore.dev> <585457.rc4525037763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585457#discussion_r4528657188
X-GitHub-Login: FKouhai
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

doesn't seem to be the case, at least based on what I see here
https://github.com/NixOS/nixpkgs/blob/9a7c6870c27c1e820729345cecf2b782b61b24ee/pkgs/build-support/rust/build-rust-package/default.nix#L81
