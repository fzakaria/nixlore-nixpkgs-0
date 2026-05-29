From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 11:16:32 +0000
Message-ID: <525519.rc3323947176@nixpkgs.nixlore.dev>
In-Reply-To: <525519.patch.9eccc1e26999@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev> <525519.patch.9eccc1e26999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#discussion_r3323947176
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1261,18 +1262,52 @@ rec {
> [...]
> +          else
> +            {
> +              headError =
> +                if nulls.wrong == [ ] then
> +                  null
> +                else
> +                  {
> +                    message = "The option `${showOption loc}` is defined both null and not null, in ${showFiles (getFiles defs)}.";

Should we concatenate with `checkedAndMerged.headError.message or ""` here? Or is it fine for `headError` to not show elem-type errors when there is an outer-type error?
