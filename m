From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Tue, 01 Sep 2026 11:18:34 +0000
Message-ID: <517881.rc3903560392@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3903560392
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -920,7 +962,7 @@ let
>                (head optionDecls).options.type.description or "<no description>"
>              }' does not support nested options.\n${showRawDecls loc nonOptions}"
>          else
> -          mergeModules' loc decls defns
> +          mergeModules' loc decls (pushedDownDefinitionsByName.${name} or [ ])
>        ) declsByName;
> 
>        matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;

`n` is unused here, should be `_n:` or `_:` for dead-nix/other linters.
