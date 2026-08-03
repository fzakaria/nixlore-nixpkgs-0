From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Mon, 03 Aug 2026 14:36:34 +0000
Message-ID: <546701.rc3704891383@nixpkgs.nixlore.dev>
In-Reply-To: <546701.rc3669065284@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.rc3669065284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3704891383
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -209,10 +209,38 @@ let
> [...]
> +
> +  enableExternalInterpreterDefault =
> +    isCross && crossSupport.canProxyTH && crossSupport.needsExternalInterpreterSetup;
>  in
>  {
>    pname,
> -  dontStrip ? stdenv.hostPlatform.isGhcjs,
> +  dontStrip ? dontStripDefault,

It's been years, and the interpreter hasn't done this. I understand your reasoning, and I'd love to see better logic on the cppnix side - but that just doesn't exist right now, and eval performance is a huge problem.
