From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Tue, 11 Nov 2025 00:02:18 +0000
Message-ID: <453248.rc2512370296@nixpkgs.nixlore.dev>
In-Reply-To: <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev> <453248.patch.9587a2345ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#discussion_r2512370296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
> @@ -34,30 +35,35 @@ buildGoModule rec {
> [...]
> -  postInstall = lib.concatMapStringsSep "\n" (bin: ''
> -    export bin=''$${bin}
> -    export outputBin=bin
> +  postInstall = lib.concatMapStringsSep "\n" (
> +    bin:
> +    ''
> +      export bin=''$${bin}
> +      export outputBin=bin

I would expect outputBin to be a nix attribute on the same level as postInstall. I first thought this would be used in bash code and it took me a bit to realise how it really works.

Maybe it is only a concidence that it collides with an attribute on the same level 😅
