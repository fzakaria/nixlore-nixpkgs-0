From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 15:26:27 +0000
Message-ID: <573955.rc4296312029@nixpkgs.nixlore.dev>
In-Reply-To: <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4296312029
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
> @@ -79,13 +79,50 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          throw "Unsupported platform architecture";
> +    in
> +    {
> +      bootImage = "${unixOrWin}-${arch.a}.${arch.b}";
> +      makeTarget = "${os}-${arch.a}-${arch.b}";
> +    };
> +
> +  makeTarget = finalAttrs.archParameters.makeTarget;

This all looks good to me BTW. This should be ‘easily’ overridable too in the future.
