From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Tue, 28 Jul 2026 21:06:50 +0000
Message-ID: <546701.rc3669189786@nixpkgs.nixlore.dev>
In-Reply-To: <546701.rc3669065284@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.rc3669065284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3669189786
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

I can get rid of most of them, but it's _really_ worth it to get rid of the large computed values. Could I keep the important ones outside?
