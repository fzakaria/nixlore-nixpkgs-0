From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: fix hydra buildfailure from issue #585359
Date: Tue, 10 Nov 2026 20:26:03 +0000
Message-ID: <585457.rc4530107550@nixpkgs.nixlore.dev>
In-Reply-To: <585457.rc4525037763@nixpkgs.nixlore.dev>
References: <585457@nixpkgs.nixlore.dev> <585457.rc4525037763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585457#discussion_r4530107550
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

the build failed because they weren't set, for onig, I wasnt aware of that  new addition, although according to the release notes section, it doesnt cover the onig one and would only seem to cover openssl, which at that point im not sure if it's more beneficial to use the hook + setup the envar for onig or just keep both envars there
