From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 13:29:43 +0000
Message-ID: <525519.rc3324632427@nixpkgs.nixlore.dev>
In-Reply-To: <525519.rc3323947176@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev> <525519.rc3323947176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#discussion_r3324632427
X-GitHub-Login: hsjobeki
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

Like this looks more correct. Concat would be like showing two errors at the same time, which is a new concept.
