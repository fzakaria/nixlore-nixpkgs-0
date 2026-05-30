From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pdftotext: fix build
Date: Sat, 30 May 2026 10:13:02 +0000
Message-ID: <525219.rc3328550183@nixpkgs.nixlore.dev>
In-Reply-To: <525219.rc3319320335@nixpkgs.nixlore.dev>
References: <525219@nixpkgs.nixlore.dev> <525219.rc3319320335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525219#discussion_r3328550183
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2571,20 +2571,41 @@ with haskellLib;
> [...]
>    zinza = dontCheck super.zinza;
>  
> -  pdftotext = overrideCabal (drv: {
> -    jailbreak = true;
> -    postPatch = ''
> +  pdftotext =
> +    let
> +      decodeSourceHutMboxPatch = lib.escapeShellArgs [

I think it's a fine solution!
