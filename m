From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sat, 30 Aug 2025 08:45:24 +0000
Message-ID: <437972.rc2311863535@nixpkgs.nixlore.dev>
In-Reply-To: <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.patch.dd3223524116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2311863535
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1195,11 +1196,21 @@ let
> [...]
>                { value, file }:
> -              if isAttrs value && shorthandOnlyDefinesConfig then
> +              if isAttrs value && (onlyDefinesConfig || shorthandOnlyDefinesConfig) then
>                  {
>                    _file = file;
>                    config = value;
>                  }
> +              else if isFunction value && onlyDefinesConfig then

I am not sure if we should do this here because we have module import logic in module.nix already. 
That also handles i.e. string types and might have other divergent logic. It would be a bit suprising to get different import logic
