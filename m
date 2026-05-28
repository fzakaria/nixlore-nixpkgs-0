From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pdftotext: fix build
Date: Thu, 28 May 2026 16:38:42 +0000
Message-ID: <525219.rc3319320335@nixpkgs.nixlore.dev>
In-Reply-To: <525219.patch.2c849612905f@nixpkgs.nixlore.dev>
References: <525219@nixpkgs.nixlore.dev> <525219.patch.2c849612905f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525219#discussion_r3319320335
X-GitHub-Login: mpscholten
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

This is terrible, but I haven't found a better way. Open for any help how this could be done without this decoding step.

One alternative could be to pull the patches from my git fork at https://github.com/mpscholten/pdftotext
