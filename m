From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Thu, 22 Oct 2026 13:41:50 +0000
Message-ID: <575988.rc4349045787@nixpkgs.nixlore.dev>
In-Reply-To: <575988.r5615160444@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.r5615160444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4349045787
X-GitHub-Login: doronbehar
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

Do we need both of them?
