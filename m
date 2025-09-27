From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:11:25 +0000
Message-ID: <438559.rc2384206529@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384206529
X-GitHub-Login: MattSturgeon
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

Interesting that this _hasn't_ actually removed all redundant parens:

```suggestion
        drv // listToAttrs outputsList // { all = map (x: x.value) outputsList; } // passthru;
```

...is this a libnixf bug?
