From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Wed, 10 Jun 2026 13:49:09 +0000
Message-ID: <517881.rc3388837658@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3388837658
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1521,23 +1521,21 @@ let
> [...]
> -                ${k} = def // {
> -                  inherit value;
> -                };
> -              }
> -            )) (pushDownProperties value)
> -          ) opt.definitionsWithLocations
> -        )
> +      defsByAttr = concatLists (

I think the variable name needs to be updated since you moved the zip out this is a list of defs, not grouped by name
