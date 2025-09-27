From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:43:03 +0000
Message-ID: <438559.rc2384219259@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2384206529@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2384206529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384219259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -395,7 +395,7 @@ rec {
>        outputs = drv.outputs or [ "out" ];
>  
>        commonAttrs =
> -        drv // (listToAttrs outputsList) // ({ all = map (x: x.value) outputsList; }) // passthru;
> +        drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;

I'm not sure whether it's a bug. I think I read somewhere upstream that nixd doesn't implement these rules 100% exact, but more on a "which cases can I easily identify?". I.e. there's a trade-off implied between correctness and how much effort it is to implement.

I can very well see this happening here: It seems to be easy to detect redundant parens around a construct like `{ ... }` which is a single node? Not sure how the function call to `listToAttrs outputsList` is represented there.
