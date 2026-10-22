From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Thu, 22 Oct 2026 13:45:46 +0000
Message-ID: <575988.rc4349087827@nixpkgs.nixlore.dev>
In-Reply-To: <575988.rc4349045787@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.rc4349045787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4349087827
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime/package.nix b/pkgs/by-name/qu/quartus-prime/package.nix
> @@ -281,8 +283,19 @@ buildFHSEnv (finalAttrs: {
> [...]
> +      .${variant'};
>    };
>  
> -  inherit (unwrapped) meta;
> +  meta = lib.recursiveUpdate unwrapped.meta (
> +    lib.optionalAttrs (!configured) {
> +      broken = true;
> +      problems.broken.message = ''

oh yeah you're right, just double checked, just need the broken.message
