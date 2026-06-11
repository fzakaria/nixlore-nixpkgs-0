From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Thu, 11 Jun 2026 10:08:37 +0000
Message-ID: <517881.rc3395015886@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3388837658@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3388837658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3395015886
X-GitHub-Login: roberth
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

Tbh I wouldn't know what to call it, and conceptually it's the same mapping. Just not "indexed".
