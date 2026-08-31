From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Mon, 31 Aug 2026 18:43:51 +0000
Message-ID: <555141.rc3897330174@nixpkgs.nixlore.dev>
In-Reply-To: <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3897330174
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -69,9 +75,19 @@ buildGoModule (finalAttrs: {
>      cp -R ${finalAttrs.frontend}/public/assets public/
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/opengist \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          git

Could be `gitMinimal` but I think `git` is good.
