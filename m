From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vors: 3.1.0 -> 5.0.0
Date: Wed, 13 Aug 2025 13:54:42 +0000
Message-ID: <433161.rc2273560975@nixpkgs.nixlore.dev>
In-Reply-To: <433161.rc2272708929@nixpkgs.nixlore.dev>
References: <433161@nixpkgs.nixlore.dev> <433161.rc2272708929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433161#discussion_r2273560975
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
> @@ -36,21 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    runHook postBuild
>    '';
>  
> +  tags = [ "nolibopusfile" ];
> +
>    installPhase = ''
>      runHook preInstall
>      mkdir -p "$out"/bin

> What do you mean? I think this is needed so that it will not try to build libopusfile which it bundles in the sources.

Really? That's very peculiar. If so it should be explained in a comment.
